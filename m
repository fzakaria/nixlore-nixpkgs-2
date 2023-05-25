From: "Yaya" <mak@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitlab-container-registry: init at 3.74.0
Date: Thu, 25 May 2023 08:09:30 +0000
Message-ID: <233945.patch.0eaf832c9f18@nixpkgs.nixlore.dev>
In-Reply-To: <233945@nixpkgs.nixlore.dev>
References: <233945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233945/commits/0eaf832c9f182c9882685537b31b8057a173bd5f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With version 15.8 GitLab deprecates the use of an "external" container
registry (in our case pkgs.docker-distribution). The external registry
will be replaced with this fork that contains extra functionality that
GitLab uses internally. See
https://gitlab.com/gitlab-org/container-registry/-/blob/master/docs-gitlab/README.md

(cherry picked from commit 4afee948dc46b96b000ebda7607814803bf2e2b7)
---
 .../gitlab-container-registry/default.nix     |  30 +++++
 .../version-management/gitlab/update.py       | 125 ++++++++++++++----
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 134 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/applications/version-management/gitlab/gitlab-container-registry/default.nix

diff --git a/pkgs/applications/version-management/gitlab/gitlab-container-registry/default.nix b/pkgs/applications/version-management/gitlab/gitlab-container-registry/default.nix
new file mode 100644
index 000000000000..edd2b0660912
--- /dev/null
+++ b/pkgs/applications/version-management/gitlab/gitlab-container-registry/default.nix
@@ -0,0 +1,30 @@
+{ lib, buildGoModule, fetchFromGitLab }:
+
+buildGoModule rec {
+  pname = "gitlab-container-registry";
+  version = "3.74.0";
+  rev = "v${version}-gitlab";
+
+  src = fetchFromGitLab {
+    owner = "gitlab-org";
+    repo = "container-registry";
+    inherit rev;
+    sha256 = "sha256-fwMu45OFfNgFgMyQFWfvmM3Qv+co1ofsZLL44OoW9Wo=";
+  };
+
+  vendorHash = "sha256-9rO2GmoFZrNA3Udaktn8Ek9uM8EEoc0I3uv4UEq1c1k=";
+
+  postPatch = ''
+    substituteInPlace health/checks/checks_test.go \
+      --replace \
+        'func TestHTTPChecker(t *testing.T) {' \
+        'func TestHTTPChecker(t *testing.T) { t.Skip("Test requires network connection")'
+  '';
+
+  meta = with lib; {
+    description = "The GitLab Docker toolset to pack, ship, store, and deliver content";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ yayayayaka xanderio ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/applications/version-management/gitlab/update.py b/pkgs/applications/version-management/gitlab/update.py
index bfdf51d49b41..04bf9401e539 100755
--- a/pkgs/applications/version-management/gitlab/update.py
+++ b/pkgs/applications/version-management/gitlab/update.py
@@ -1,9 +1,8 @@
 #!/usr/bin/env nix-shell
-#! nix-shell -I nixpkgs=../../../.. -i python3 -p bundix bundler nix-update nix nix-universal-prefetch python3 python3Packages.requests python3Packages.click python3Packages.click-log python3Packages.packaging prefetch-yarn-deps
+#! nix-shell -I nixpkgs=../../../.. -i python3 -p bundix bundler nix-update nix nix-universal-prefetch python3 python3Packages.requests python3Packages.click python3Packages.click-log python3Packages.packaging prefetch-yarn-deps git
 
 import click
 import click_log
-import os
 import re
 import logging
 import subprocess
@@ -15,11 +14,14 @@ from typing import Iterable
 
 import requests
 
-logger = logging.getLogger(__name__)
+NIXPKGS_PATH = pathlib.Path(__file__).parent / '../../../../'
+GITLAB_DIR = pathlib.Path(__file__).parent
 
+logger = logging.getLogger(__name__)
+click_log.basic_config(logger)
 
 class GitLabRepo:
-    version_regex = re.compile(r"^v\d+\.\d+\.\d+(\-rc\d+)?(\-ee)?")
+    version_regex = re.compile(r"^v\d+\.\d+\.\d+(\-rc\d+)?(\-ee)?(\-gitlab)?")
     def __init__(self, owner: str = 'gitlab-org', repo: str = 'gitlab'):
         self.owner = owner
         self.repo = repo
@@ -30,14 +32,15 @@ class GitLabRepo:
 
     @property
     def tags(self) -> Iterable[str]:
+        """Returns a sorted list of repository tags"""
         r = requests.get(self.url + "/refs?sort=updated_desc&ref=master").json()
         tags = r.get("Tags", [])
 
         # filter out versions not matching version_regex
         versions = list(filter(self.version_regex.match, tags))
 
-        # sort, but ignore v and -ee for sorting comparisons
-        versions.sort(key=lambda x: Version(x.replace("v", "").replace("-ee", "")), reverse=True)
+        # sort, but ignore v, -ee and -gitlab for sorting comparisons
+        versions.sort(key=lambda x: Version(x.replace("v", "").replace("-ee", "").replace("-gitlab", "")), reverse=True)
         return versions
 
     def get_git_hash(self, rev: str):
@@ -59,8 +62,8 @@ class GitLabRepo:
         """
         # strip v prefix
         version = re.sub(r"^v", '', tag)
-        # strip -ee suffix
-        return re.sub(r"-ee$", '', version)
+        # strip -ee and -gitlab suffixes
+        return re.sub(r"-(ee|gitlab)$", '', version)
 
     def get_file(self, filepath, rev):
         """
@@ -96,8 +99,7 @@ def _get_data_json():
 
 def _call_nix_update(pkg, version):
     """calls nix-update from nixpkgs root dir"""
-    nixpkgs_path = pathlib.Path(__file__).parent / '../../../../'
-    return subprocess.check_output(['nix-update', pkg, '--version', version], cwd=nixpkgs_path)
+    return subprocess.check_output(['nix-update', pkg, '--version', version], cwd=NIXPKGS_PATH)
 
 
 @click_log.simple_verbosity_option(logger)
@@ -109,16 +111,13 @@ def cli():
 @cli.command('update-data')
 @click.option('--rev', default='latest', help='The rev to use (vX.Y.Z-ee), or \'latest\'')
 def update_data(rev: str):
-    """Update data.nix"""
-    repo = GitLabRepo()
+    """Update data.json"""
+    logger.info("Updating data.json")
 
-    if rev == 'latest':
-        # filter out pre and re releases
+    repo = GitLabRepo()
+    if rev == "latest":
+        # filter out pre and rc releases
         rev = next(filter(lambda x: not ('rc' in x or x.endswith('pre')), repo.tags))
-    logger.debug(f"Using rev {rev}")
-
-    version = repo.rev2version(rev)
-    logger.debug(f"Using version {version}")
 
     data_file_path = pathlib.Path(__file__).parent / 'data.json'
 
@@ -132,8 +131,9 @@ def update_data(rev: str):
 @cli.command('update-rubyenv')
 def update_rubyenv():
     """Update rubyEnv"""
+    logger.info("Updating gitlab")
     repo = GitLabRepo()
-    rubyenv_dir = pathlib.Path(__file__).parent / f"rubyEnv"
+    rubyenv_dir = pathlib.Path(__file__).parent / "rubyEnv"
 
     # load rev from data.json
     data = _get_data_json()
@@ -152,7 +152,7 @@ def update_rubyenv():
     subprocess.check_output(['sh', '-c', f'curl -L https://gitlab.com/gitlab-org/gitlab/-/archive/v{version}-ee/gitlab-v{version}-ee.tar.bz2?path=vendor/gems | tar -xj --strip-components=3'], cwd=f'{rubyenv_dir}/vendor/gems')
 
     # Undo our gemset.nix patches so that bundix runs through
-    subprocess.check_output(['sed', '-i', '-e', '1d', '-e', 's:\\${src}/::g' , 'gemset.nix'], cwd=rubyenv_dir)
+    subprocess.check_output(['sed', '-i', '-e', '1d', '-e', 's:\\${src}/::g', 'gemset.nix'], cwd=rubyenv_dir)
 
     subprocess.check_output(['bundle', 'lock'], cwd=rubyenv_dir)
     subprocess.check_output(['bundix'], cwd=rubyenv_dir)
@@ -165,6 +165,7 @@ def update_rubyenv():
 @cli.command('update-gitaly')
 def update_gitaly():
     """Update gitaly"""
+    logger.info("Updating gitaly")
     data = _get_data_json()
     gitaly_server_version = data['passthru']['GITALY_SERVER_VERSION']
     repo = GitLabRepo(repo='gitaly')
@@ -182,15 +183,33 @@ def update_gitaly():
 
 @cli.command('update-gitlab-pages')
 def update_gitlab_pages():
-    """Update gitlab-shell"""
+    """Update gitlab-pages"""
+    logger.info("Updating gitlab-pages")
     data = _get_data_json()
     gitlab_pages_version = data['passthru']['GITLAB_PAGES_VERSION']
     _call_nix_update('gitlab-pages', gitlab_pages_version)
 
+def get_container_registry_version() -> str:
+    """Returns the version attribute of gitlab-container-registry"""
+    return str(subprocess.check_output(
+        [
+            'nix',
+            '--experimental-features',
+            'nix-command',
+            'eval',
+            '-f',
+            '.',
+            '--raw',
+            'gitlab-container-registry.version'
+        ],
+        cwd=NIXPKGS_PATH
+    ))
+
 
 @cli.command('update-gitlab-shell')
 def update_gitlab_shell():
     """Update gitlab-shell"""
+    logger.info("Updating gitlab-shell")
     data = _get_data_json()
     gitlab_shell_version = data['passthru']['GITLAB_SHELL_VERSION']
     _call_nix_update('gitlab-shell', gitlab_shell_version)
@@ -199,23 +218,83 @@ def update_gitlab_shell():
 @cli.command('update-gitlab-workhorse')
 def update_gitlab_workhorse():
     """Update gitlab-workhorse"""
+    logger.info("Updating gitlab-workhorse")
     data = _get_data_json()
     gitlab_workhorse_version = data['passthru']['GITLAB_WORKHORSE_VERSION']
     _call_nix_update('gitlab-workhorse', gitlab_workhorse_version)
 
 
+@cli.command('update-gitlab-container-registry')
+@click.option('--rev', default='latest', help='The rev to use (vX.Y.Z-ee), or \'latest\'')
+def update_gitlab_container_registry(rev: str):
+    """Update gitlab-container-registry"""
+    logger.info("Updading gitlab-container-registry")
+    repo = GitLabRepo(repo="container-registry")
+
+    if rev == "latest":
+        rev = next(filter(lambda x: not ('rc' in x or x.endswith('pre')), repo.tags))
+
+    version = repo.rev2version(rev)
+    _call_nix_update('gitlab-container-registry', version)
+
+
 @cli.command('update-all')
 @click.option('--rev', default='latest', help='The rev to use (vX.Y.Z-ee), or \'latest\'')
+@click.option('--commit', is_flag=True, default=False, help='Commit the changes for you')
 @click.pass_context
-def update_all(ctx, rev: str):
+def update_all(ctx, rev: str, commit: bool):
     """Update all gitlab components to the latest stable release"""
+    old_data_json = _get_data_json()
+    old_container_registry_version = get_container_registry_version()
+
     ctx.invoke(update_data, rev=rev)
+
+    new_data_json = _get_data_json()
+
     ctx.invoke(update_rubyenv)
     ctx.invoke(update_gitaly)
     ctx.invoke(update_gitlab_pages)
     ctx.invoke(update_gitlab_shell)
     ctx.invoke(update_gitlab_workhorse)
-
+    if commit:
+        commit_gitlab(old_data_json['version'], new_data_json['version'], new_data_json['rev'])
+
+    ctx.invoke(update_gitlab_container_registry)
+    if commit:
+        new_container_registry_version = get_container_registry_version()
+        commit_container_registry(old_container_registry_version, new_container_registry_version)
+
+def commit_gitlab(old_version: str, new_version: str, new_rev: str) -> None:
+    """Commits the gitlab changes for you"""
+    subprocess.run(
+        ['git', 'add', 'data.json', 'rubyEnv', 'gitaly', 'gitlab-pages', 'gitlab-shell', 'gitlab-workhorse'],
+        cwd=GITLAB_DIR
+    )
+    subprocess.run(
+        [
+            'git',
+            'commit',
+            '--message',
+            f'''gitlab: {old_version} -> {new_version}\n\nhttps://gitlab.com/gitlab-org/gitlab/-/blob/{new_rev}/CHANGELOG.md'''
+        ],
+        cwd=GITLAB_DIR
+    )
+
+def commit_container_registry(old_version: str, new_version: str) -> None:
+    """Commits the gitlab-container-registry changes for you"""
+    subprocess.run(
+        ['git', 'add', 'gitlab-container-registry'],
+        cwd=GITLAB_DIR
+    )
+    subprocess.run(
+        [
+            'git',
+            'commit',
+            '--message',
+            f"gitlab-container-registry: {old_version} -> {new_version}"
+        ],
+        cwd=GITLAB_DIR
+    )
 
 if __name__ == '__main__':
     cli()
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 640593699bd7..165ec4090863 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7915,6 +7915,8 @@ with pkgs;
 
   gitlab-clippy = callPackage ../development/tools/rust/gitlab-clippy { };
 
+  gitlab-container-registry = callPackage ../applications/version-management/gitlab/gitlab-container-registry { };
+
   gitlab-pages = callPackage ../applications/version-management/gitlab/gitlab-pages { };
 
   gitlab-runner = callPackage ../development/tools/continuous-integration/gitlab-runner { };
