From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] update-python-libraries: always check PyPI
Date: Mon, 08 May 2023 18:12:45 +0000
Message-ID: <230747.patch.088ba4506635@nixpkgs.nixlore.dev>
In-Reply-To: <230747@nixpkgs.nixlore.dev>
References: <230747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230747/commits/088ba45066351a14ba479890e6e0e8f75a892c8d
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also support more Git-based fetchers. Logic for handling Git-based
fetchers is rewritten to first check PyPI for releases, then fall back
to GitHub releases and Git tags. `meta.pypiName` is added to some
packages with Git-based fetchers to facilitate this; if absent, `pname`
is used as the PyPI name by default.
---
 .../update-python-libraries.py                | 200 +++++++++++-------
 .../python-modules/ev3dev2/default.nix        |   1 +
 .../python-modules/kbcstorage/default.nix     |   1 +
 .../python-modules/laszip/default.nix         |   1 +
 .../python-modules/libvirt/default.nix        |   1 +
 .../python-modules/lz4/default.nix            |   1 +
 .../python-modules/mkdocs-minify/default.nix  |   1 +
 .../python-modules/mne-python/default.nix     |   1 +
 .../python-modules/napari-npe2/default.nix    |   1 +
 .../permissionedforms/default.nix             |   1 +
 .../python-modules/primer3/default.nix        |   1 +
 .../python-modules/py-tree-sitter/default.nix |   1 +
 .../python-modules/pyosmium/default.nix       |   1 +
 .../python-modules/python-ethtool/default.nix |   1 +
 .../python-modules/qreactor/default.nix       |   1 +
 .../python-modules/rtslib/default.nix         |   1 +
 .../python-modules/tcxparser/default.nix      |   1 +
 .../trino-python-client/default.nix           |   1 +
 .../python-modules/usbtmc/default.nix         |   1 +
 .../python-modules/vncdo/default.nix          |   1 +
 pkgs/stdenv/generic/check-meta.nix            |   4 +
 21 files changed, 142 insertions(+), 81 deletions(-)

diff --git a/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py b/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
index 970da7c5c5a4..55bea74b6024 100755
--- a/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
+++ b/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
@@ -71,7 +71,7 @@ def _get_values(attribute, text):
     return values
 
 
-def _get_attr_value(attr_path: str) -> Optional[Any]:
+def _get_attr_value(attr_path: str, def_value: Optional[Any] = None) -> Optional[Any]:
     try:
         response = subprocess.check_output([
             "nix",
@@ -83,7 +83,7 @@ def _get_attr_value(attr_path: str) -> Optional[Any]:
         ])
         return json.loads(response.decode())
     except (subprocess.CalledProcessError, ValueError):
-        return None
+        return def_value
 
 
 def _get_unique_value(attribute, text):
@@ -205,18 +205,26 @@ def _determine_latest_version(current_version, target, versions):
     return (max(sorted(versions))).raw_version
 
 
-def _get_latest_version_pypi(package, extension, current_version, target):
-    """Get latest version and hash from PyPI."""
-    url = "{}/{}/json".format(INDEX, package)
-    json = _fetch_page(url)
+def _get_latest_version_pypi(pypi_name, old_version, target):
+    if pypi_name is None:
+        raise ValueError(f"meta.pypiName is null")
+
+    json = _fetch_page(f'{INDEX}/{pypi_name}/json')
 
     versions = json['releases'].keys()
-    version = _determine_latest_version(current_version, target, versions)
+    new_version = _determine_latest_version(old_version, target, versions)
 
     try:
-        releases = json['releases'][version]
+        releases = json['releases'][new_version]
     except KeyError as e:
-        raise KeyError('Could not find version {} for {}'.format(version, package)) from e
+        raise KeyError(f"Could not find version {new_version} for {pypi_name}") from e
+
+    return new_version, releases
+
+
+def _get_latest_from_pypi(attr_path, pypi_name, extension, old_version, target):
+    """Get latest version and hash from PyPI."""
+    version, releases = _get_latest_version_pypi(pypi_name, old_version, target)
     for release in releases:
         if release['filename'].endswith(extension):
             # TODO: In case of wheel we need to do further checks!
@@ -227,7 +235,7 @@ def _get_latest_version_pypi(package, extension, current_version, target):
     return version, sha256, None
 
 
-def _get_latest_version_github(package, extension, current_version, target):
+def _get_latest_from_git(attr_path, pypi_name, extension, old_version, target):
     def strip_prefix(tag):
         return re.sub("^[^0-9]*", "", tag)
 
@@ -235,77 +243,97 @@ def _get_latest_version_github(package, extension, current_version, target):
         matches = re.findall(r"^([^0-9]*)", string)
         return next(iter(matches), "")
 
-    # when invoked as an updateScript, UPDATE_NIX_ATTR_PATH will be set
-    # this allows us to work with packages which live outside of python-modules
-    attr_path = os.environ.get("UPDATE_NIX_ATTR_PATH", f"python3Packages.{package}")
-    try:
-        homepage = subprocess.check_output(
-            ["nix", "eval", "-f", f"{NIXPKGS_ROOT}/default.nix", "--raw", f"{attr_path}.src.meta.homepage"])\
-            .decode('utf-8')
-    except Exception as e:
-        raise ValueError(f"Unable to determine homepage: {e}")
-    owner_repo = homepage[len("https://github.com/"):]  # remove prefix
-    owner, repo = owner_repo.split("/")
-
-    url = f"https://api.github.com/repos/{owner}/{repo}/releases"
-    all_releases = _fetch_github(url)
-    releases = list(filter(lambda x: not x['prerelease'], all_releases))
-
-    if len(releases) == 0:
-        raise ValueError(f"{homepage} does not contain any stable releases")
-
-    versions = map(lambda x: strip_prefix(x['tag_name']), releases)
-    version = _determine_latest_version(current_version, target, versions)
+    gitRepoUrl = _get_attr_value(f'{attr_path}.src.gitRepoUrl')
+    if gitRepoUrl is None:
+        raise ValueError(f"no gitRepoUrl for {attr_path}")
 
-    release = next(filter(lambda x: strip_prefix(x['tag_name']) == version, releases))
-    prefix = get_prefix(release['tag_name'])
+    # First, try to get the latest published version from PyPI. Then, if this
+    # is a GitHub repo, get the latest release published there. After that, if
+    # we still don't have a new version, use the latest Git tag as a last
+    # resort.
+    version = None
+    try:
+        version = _get_latest_version_pypi(pypi_name, old_version, target)[0]
+    except ValueError:
+        if gitRepoUrl.startswith('https://github.com/'):
+            owner = _get_attr_value(f'{attr_path}.src.owner')
+            repo = _get_attr_value(f'{attr_path}.src.repo')
+            all_releases = _fetch_github(f'https://api.github.com/repos/{owner}/{repo}/releases')
+            releases = [x for x in all_releases if not x['prerelease']]
+
+            if len(releases) > 0:
+                versions = (strip_prefix(x['tag_name']) for x in releases)
+                version = _determine_latest_version(old_version, target, versions)
+
+    prefix = None
+    raw_tags = subprocess.check_output(
+        [GIT, 'ls-remote', '--tags', '--ref', '--sort=-v:refname', gitRepoUrl])\
+        .decode('utf-8').strip()
+    tags = [] if raw_tags == '' else [line.split('refs/tags/', 1)[1] for line in raw_tags.split('\n')]
+    if version is None:
+        if len(tags) == 0:
+            raise ValueError(f"{gitRepoUrl} contains no tags")
+        version = _determine_latest_version(old_version, target, map(strip_prefix, tags))
+    for tag_name in tags:
+        if strip_prefix(tag_name) == version:
+            prefix = get_prefix(tag_name)
+            break
+    if prefix is None:
+        raise ValueError(f"{gitRepoUrl} does not contain a tag matching {version}")
 
-    # some attributes require using the fetchgit
-    git_fetcher_args = []
-    if (_get_attr_value(f"{attr_path}.src.fetchSubmodules")):
-        git_fetcher_args.append("--fetch-submodules")
-    if (_get_attr_value(f"{attr_path}.src.fetchLFS")):
-        git_fetcher_args.append("--fetch-lfs")
-    if (_get_attr_value(f"{attr_path}.src.leaveDotGit")):
-        git_fetcher_args.append("--leave-dotGit")
+    try:
+        src_data = json.loads(subprocess.check_output([
+            'nix',
+            '--extra-experimental-features', 'nix-command',
+            'eval', '--impure', '--json', '--expr',
+            f'''
+                with import {NIXPKGS_ROOT}/default.nix {{ }};
+                lib.filterAttrs
+                   (k: v: builtins.elem k ["name" "url" "fetchSubmodules" "fetchLFS" "leaveDotGit"])
+                   ({attr_path}.src.override {{ rev = "refs/tags/{tag_name}"; }})
+            '''])
+            .decode('utf-8'))
+    except Exception as e:
+        raise ValueError(f"Unable to read from {attr_path}.src") from e
 
-    if git_fetcher_args:
+    url = src_data['url']
+    if url == gitRepoUrl:
         algorithm = "sha256"
         cmd = [
-            "nix-prefetch-git",
-            f"https://github.com/{owner}/{repo}.git",
-            "--hash", algorithm,
-            "--rev", f"refs/tags/{release['tag_name']}"
+            'nix-prefetch-git',
+            gitRepoUrl,
+            '--hash', algorithm,
+            '--rev', f'refs/tags/{tag_name}'
         ]
-        cmd.extend(git_fetcher_args)
+        if src_data.get('fetchSubmodules'):
+            cmd.append('--fetch-submodules')
+        if src_data.get('fetchLFS'):
+            cmd.append('--fetch-lfs')
+        if src_data.get('leaveDotGit'):
+            cmd.append('--leave-dotGit')
+
         response = subprocess.check_output(cmd)
         document = json.loads(response.decode())
         hash = _hash_to_sri(algorithm, document[algorithm])
     else:
-        try:
-            hash = subprocess.check_output([
-                "nix-prefetch-url",
-                "--type", "sha256",
-                "--unpack",
-                f"{release['tarball_url']}"
-            ], stderr=subprocess.DEVNULL).decode('utf-8').strip()
-        except (subprocess.CalledProcessError, UnicodeError):
-            # this may fail if they have both a branch and a tag of the same name, attempt tag name
-            tag_url = str(release['tarball_url']).replace("tarball","tarball/refs/tags")
-            hash = subprocess.check_output([
-                "nix-prefetch-url",
-                "--type", "sha256",
-                "--unpack",
-                tag_url
-            ], stderr=subprocess.DEVNULL).decode('utf-8').strip()
+        hash = subprocess.check_output([
+            "nix-prefetch-url",
+            "--type", "sha256",
+            "--unpack",
+            '--name', src_data['name'],
+            # ^ keeps nix-store-forbidden characters in URL (see fetchFromGitLab) from causing problems
+            url
+        ], stderr=subprocess.DEVNULL).decode('utf-8').strip()
 
     return version, hash, prefix
 
 
 FETCHERS = {
-    'fetchFromGitHub'   :   _get_latest_version_github,
-    'fetchPypi'         :   _get_latest_version_pypi,
-    'fetchurl'          :   _get_latest_version_pypi,
+    'fetchgit'          :   _get_latest_from_git,
+    'fetchFromGitHub'   :   _get_latest_from_git,
+    'fetchFromGitLab'   :   _get_latest_from_git,
+    'fetchPypi'         :   _get_latest_from_pypi,
+    'fetchurl'          :   _get_latest_from_pypi,
 }
 
 
@@ -365,7 +393,7 @@ def _determine_extension(text, fetcher):
         if 'pypi' not in url:
             raise ValueError('url does not point to PyPI.')
 
-    elif fetcher == 'fetchFromGitHub':
+    else:
         extension = "tar.gz"
 
     return extension
@@ -377,11 +405,17 @@ def _update_package(path, target):
     with open(path, 'r') as f:
         text = f.read()
 
-    # Determine pname. Many files have more than one pname
-    pnames = _get_values('pname', text)
+    # when invoked as an updateScript, UPDATE_NIX_ATTR_PATH will be set
+    # this allows us to work with packages which live outside of python-modules
+    if env_attr_path := os.environ.get('UPDATE_NIX_ATTR_PATH'):
+        pnames = [_get_attr_value(f'{env_attr_path}.pname')]
+        old_version = _get_attr_value(f'{env_attr_path}.version')
+    else:
+        # Determine pname. Many files have more than one pname
+        pnames = _get_values('pname', text)
 
-    # Determine version.
-    version = _get_unique_value('version', text)
+        # Determine version.
+        old_version = _get_unique_value('version', text)
 
     # First we check how many fetchers are mentioned.
     fetcher = _determine_fetcher(text)
@@ -391,22 +425,26 @@ def _update_package(path, target):
     # Attempt a fetch using each pname, e.g. backports-zoneinfo vs backports.zoneinfo
     successful_fetch = False
     for pname in pnames:
-        if BULK_UPDATE and _skip_bulk_update(f"python3Packages.{pname}"):
+        attr_path = env_attr_path or f'python3Packages.{pname}'
+
+        if BULK_UPDATE and _skip_bulk_update(attr_path):
             raise ValueError(f"Bulk update skipped for {pname}")
         try:
-            new_version, new_sha256, prefix = FETCHERS[fetcher](pname, extension, version, target)
+            pypi_name = _get_attr_value(f'{attr_path}.meta.pypiName', pname)
+            new_version, new_sha256, prefix = FETCHERS[fetcher](attr_path, pypi_name, extension, old_version, target)
             successful_fetch = True
             break
-        except ValueError:
+        except ValueError as e:
+            logging.info(f"Error attempting {pname}: {e}")
             continue
 
     if not successful_fetch:
         raise ValueError(f"Unable to find correct package using these pnames: {pnames}")
 
-    if new_version == version:
+    if new_version == old_version:
         logging.info("Path {}: no update available for {}.".format(path, pname))
         return False
-    elif Version(new_version) <= Version(version):
+    elif Version(new_version) <= Version(old_version):
         raise ValueError("downgrade for {}.".format(pname))
     if not new_sha256:
         raise ValueError("no file available for {}.".format(pname))
@@ -418,7 +456,7 @@ def _update_package(path, target):
     sri_hash = _hash_to_sri("sha256", new_sha256)
 
     # retrieve the old output hash for a more precise match
-    if old_hash := _get_attr_value(f"python3Packages.{pname}.src.outputHash"):
+    if old_hash := _get_attr_value(f'{attr_path}.src.outputHash'):
         # fetchers can specify a sha256, or a sri hash
         try:
             text = _replace_value('hash', sri_hash, text, old_hash)
@@ -427,8 +465,8 @@ def _update_package(path, target):
     else:
         raise ValueError(f"Unable to retrieve old hash for {pname}")
 
-    if fetcher == 'fetchFromGitHub':
-        # in the case of fetchFromGitHub, it's common to see `rev = version;` or `rev = "v${version}";`
+    if prefix is not None:
+        # in the case of fetchFromGit{Hub,Lab}, it's common to see `rev = version;` or `rev = "v${version}";`
         # in which no string value is meant to be substituted. However, we can just overwrite the previous value.
         regex = r'(rev\s+=\s+[^;]*;)'
         regex = re.compile(regex)
@@ -447,13 +485,13 @@ def _update_package(path, target):
     with open(path, 'w') as f:
         f.write(text)
 
-        logging.info("Path {}: updated {} from {} to {}".format(path, pname, version, new_version))
+        logging.info(f"Path {path}: updated {pname} from {old_version} to {new_version}")
 
     result = {
         'path'  : path,
         'target': target,
         'pname': pname,
-        'old_version'   : version,
+        'old_version'   : old_version,
         'new_version'   : new_version,
         #'fetcher'       : fetcher,
         }
diff --git a/pkgs/development/python-modules/ev3dev2/default.nix b/pkgs/development/python-modules/ev3dev2/default.nix
index 5afbb7da655f..7908775ed2d8 100644
--- a/pkgs/development/python-modules/ev3dev2/default.nix
+++ b/pkgs/development/python-modules/ev3dev2/default.nix
@@ -33,5 +33,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/ev3dev/ev3dev-lang-python";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ emilytrau ];
+    pypiName = "python-ev3dev2";
   };
 }
diff --git a/pkgs/development/python-modules/kbcstorage/default.nix b/pkgs/development/python-modules/kbcstorage/default.nix
index 199ab908efd7..2a7ccc44364c 100644
--- a/pkgs/development/python-modules/kbcstorage/default.nix
+++ b/pkgs/development/python-modules/kbcstorage/default.nix
@@ -63,5 +63,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/keboola/sapi-python-client/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ mrmebelman ];
+    pypiName = "kbcstorage";
   };
 }
diff --git a/pkgs/development/python-modules/laszip/default.nix b/pkgs/development/python-modules/laszip/default.nix
index cefd2d5f6e1a..32f942f7f0b3 100644
--- a/pkgs/development/python-modules/laszip/default.nix
+++ b/pkgs/development/python-modules/laszip/default.nix
@@ -53,6 +53,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/tmontaigu/laszip-python";
     license = licenses.mit;
     maintainers = with maintainers; [ matthewcroughan ];
+    pypiName = "laszip";
   };
 }
 
diff --git a/pkgs/development/python-modules/libvirt/default.nix b/pkgs/development/python-modules/libvirt/default.nix
index 9f34ffcf348f..89e73547622b 100644
--- a/pkgs/development/python-modules/libvirt/default.nix
+++ b/pkgs/development/python-modules/libvirt/default.nix
@@ -24,5 +24,6 @@ buildPythonPackage rec {
     description = "libvirt Python bindings";
     license = licenses.lgpl2;
     maintainers = [ maintainers.fpletz ];
+    pypiName = "libvirt-python";
   };
 }
diff --git a/pkgs/development/python-modules/lz4/default.nix b/pkgs/development/python-modules/lz4/default.nix
index e172cf2f97cd..22652ecd1a60 100644
--- a/pkgs/development/python-modules/lz4/default.nix
+++ b/pkgs/development/python-modules/lz4/default.nix
@@ -62,5 +62,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/python-lz4/python-lz4/releases/tag/v${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ costrouc ];
+    pypiName = "lz4";
   };
 }
diff --git a/pkgs/development/python-modules/mkdocs-minify/default.nix b/pkgs/development/python-modules/mkdocs-minify/default.nix
index 462768eed799..b696278af5a1 100644
--- a/pkgs/development/python-modules/mkdocs-minify/default.nix
+++ b/pkgs/development/python-modules/mkdocs-minify/default.nix
@@ -39,5 +39,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/byrnereese/mkdocs-minify-plugin";
     license = licenses.mit;
     maintainers = with maintainers; [ tfc ];
+    pypiName = "mkdocs-minify-plugin";
   };
 }
diff --git a/pkgs/development/python-modules/mne-python/default.nix b/pkgs/development/python-modules/mne-python/default.nix
index 46bc25672e18..fcd8b0d89f66 100644
--- a/pkgs/development/python-modules/mne-python/default.nix
+++ b/pkgs/development/python-modules/mne-python/default.nix
@@ -70,5 +70,6 @@ buildPythonPackage rec {
     homepage = "https://mne.tools";
     license = licenses.bsd3;
     maintainers = with maintainers; [ bcdarwin ];
+    pypiName = "mne";
   };
 }
diff --git a/pkgs/development/python-modules/napari-npe2/default.nix b/pkgs/development/python-modules/napari-npe2/default.nix
index dacfc5f2847e..a05e0727b6d0 100644
--- a/pkgs/development/python-modules/napari-npe2/default.nix
+++ b/pkgs/development/python-modules/napari-npe2/default.nix
@@ -60,5 +60,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/napari/npe2";
     license = licenses.bsd3;
     maintainers = with maintainers; [ SomeoneSerge ];
+    pypiName = "npe2";
   };
 }
diff --git a/pkgs/development/python-modules/permissionedforms/default.nix b/pkgs/development/python-modules/permissionedforms/default.nix
index db4f02bef915..91da81c40afe 100644
--- a/pkgs/development/python-modules/permissionedforms/default.nix
+++ b/pkgs/development/python-modules/permissionedforms/default.nix
@@ -35,5 +35,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/wagtail/permissionedforms/blob/v${version}/CHANGELOG.md";
     license = licenses.bsd3;
     maintainers = with maintainers; [ sephi ];
+    pypiName = "django-permissionedforms";
   };
 }
diff --git a/pkgs/development/python-modules/primer3/default.nix b/pkgs/development/python-modules/primer3/default.nix
index 6a82ba130a7f..b00dd5ef1959 100644
--- a/pkgs/development/python-modules/primer3/default.nix
+++ b/pkgs/development/python-modules/primer3/default.nix
@@ -31,5 +31,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/libnano/primer3-py";
     license = with licenses; [ gpl2Only ];
     maintainers = with maintainers; [ fab ];
+    pypiName = "primer3-py";
   };
 }
diff --git a/pkgs/development/python-modules/py-tree-sitter/default.nix b/pkgs/development/python-modules/py-tree-sitter/default.nix
index f8c1997220a7..5d1db1fa9a08 100644
--- a/pkgs/development/python-modules/py-tree-sitter/default.nix
+++ b/pkgs/development/python-modules/py-tree-sitter/default.nix
@@ -30,5 +30,6 @@ buildPythonPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ siraben ];
     platforms = platforms.unix;
+    pypiName = "tree-sitter";
   };
 }
diff --git a/pkgs/development/python-modules/pyosmium/default.nix b/pkgs/development/python-modules/pyosmium/default.nix
index 289f4d1c048e..a4364c3a4ce0 100644
--- a/pkgs/development/python-modules/pyosmium/default.nix
+++ b/pkgs/development/python-modules/pyosmium/default.nix
@@ -64,5 +64,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/osmcode/pyosmium/blob/v${version}/CHANGELOG.md";
     license = licenses.bsd2;
     maintainers = with maintainers; [ sikmir ];
+    pypiName = "osmium";
   };
 }
diff --git a/pkgs/development/python-modules/python-ethtool/default.nix b/pkgs/development/python-modules/python-ethtool/default.nix
index e758f4a1ef71..77fba37f6f96 100644
--- a/pkgs/development/python-modules/python-ethtool/default.nix
+++ b/pkgs/development/python-modules/python-ethtool/default.nix
@@ -30,5 +30,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/fedora-python/python-ethtool";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ elohmeier ];
+    pypiName = "ethtool";
   };
 }
diff --git a/pkgs/development/python-modules/qreactor/default.nix b/pkgs/development/python-modules/qreactor/default.nix
index e4648919d9f7..31112a36ed52 100644
--- a/pkgs/development/python-modules/qreactor/default.nix
+++ b/pkgs/development/python-modules/qreactor/default.nix
@@ -37,5 +37,6 @@ buildPythonPackage rec {
     description = "Twisted and PyQt5/qtpy eventloop integration base";
     license = licenses.mit;
     maintainers = with maintainers; [ raboof ];
+    pypiName = "qt-reactor";
   };
 }
diff --git a/pkgs/development/python-modules/rtslib/default.nix b/pkgs/development/python-modules/rtslib/default.nix
index 4814b863c2a8..fc63c4c26738 100644
--- a/pkgs/development/python-modules/rtslib/default.nix
+++ b/pkgs/development/python-modules/rtslib/default.nix
@@ -25,5 +25,6 @@ buildPythonPackage rec {
     description = "A Python object API for managing the Linux LIO kernel target";
     homepage = "https://github.com/open-iscsi/rtslib-fb";
     license = licenses.asl20;
+    pypiName = "rtslib-fb";
   };
 }
diff --git a/pkgs/development/python-modules/tcxparser/default.nix b/pkgs/development/python-modules/tcxparser/default.nix
index c011b9e32fac..133117699358 100644
--- a/pkgs/development/python-modules/tcxparser/default.nix
+++ b/pkgs/development/python-modules/tcxparser/default.nix
@@ -39,6 +39,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/vkurup/python-tcxparser";
     license = licenses.bsd2;
     maintainers = with maintainers; [ firefly-cpp ];
+    pypiName = "python-tcxparser";
   };
 }
 
diff --git a/pkgs/development/python-modules/trino-python-client/default.nix b/pkgs/development/python-modules/trino-python-client/default.nix
index 479832bf9564..c7836be4cd22 100644
--- a/pkgs/development/python-modules/trino-python-client/default.nix
+++ b/pkgs/development/python-modules/trino-python-client/default.nix
@@ -77,5 +77,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/trinodb/trino-python-client";
     license = licenses.asl20;
     maintainers = with maintainers; [ cpcloud ];
+    pypiName = "trino";
   };
 }
diff --git a/pkgs/development/python-modules/usbtmc/default.nix b/pkgs/development/python-modules/usbtmc/default.nix
index 57f2819ecc65..1030a9106278 100644
--- a/pkgs/development/python-modules/usbtmc/default.nix
+++ b/pkgs/development/python-modules/usbtmc/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage rec {
     homepage = "http://alexforencich.com/wiki/en/python-usbtmc/start";
     license = licenses.mit;
     maintainers = with maintainers; [ bjornfor ];
+    pypiName = "python-usbtmc";
   };
 }
diff --git a/pkgs/development/python-modules/vncdo/default.nix b/pkgs/development/python-modules/vncdo/default.nix
index ef33a46cc34c..055ff2b852c5 100644
--- a/pkgs/development/python-modules/vncdo/default.nix
+++ b/pkgs/development/python-modules/vncdo/default.nix
@@ -33,6 +33,7 @@ buildPythonPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ elitak ];
     platforms = with platforms; linux ++ darwin;
+    pypiName = "vncdotool";
   };
 
 }
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 63fd00d266e4..2b9a09550509 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -294,6 +294,10 @@ let
     # https://github.com/NixOS/hydra/blob/53335323ae79ca1a42643f58e520b376898ce641/doc/manual/src/jobs.md#meta-fields
     isHydraChannel = bool;
 
+    # Used by update-python-libraries for Python modules that have a PyPI name
+    # different from their pname
+    pypiName = nullOr str;
+
     # Weirder stuff that doesn't appear in the documentation?
     maxSilent = int;
     knownVulnerabilities = listOf str;
