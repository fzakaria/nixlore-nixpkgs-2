From: "Seong Yong-ju" <sei40kr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] online-judge-verify-helper: init at 5.6.0
Date: Sat, 29 Jan 2022 15:26:54 +0000
Message-ID: <157294.patch.86102dfe36af@nixpkgs.nixlore.dev>
In-Reply-To: <157294@nixpkgs.nixlore.dev>
References: <157294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157294/commits/86102dfe36afe4205b0ca6961518d2817cb7d0a5
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../online-judge-verify-helper/default.nix    |  47 +++++++
 .../fix-paths.patch                           | 119 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 168 insertions(+)
 create mode 100644 pkgs/tools/misc/online-judge-verify-helper/default.nix
 create mode 100644 pkgs/tools/misc/online-judge-verify-helper/fix-paths.patch

diff --git a/pkgs/tools/misc/online-judge-verify-helper/default.nix b/pkgs/tools/misc/online-judge-verify-helper/default.nix
new file mode 100644
index 000000000000..21f3428cb5b0
--- /dev/null
+++ b/pkgs/tools/misc/online-judge-verify-helper/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildPythonApplication
+, colorlog
+, fetchFromGitHub
+, git
+, importlab
+, online-judge-tools
+, pyyaml
+, setuptools
+, toml
+}:
+
+buildPythonApplication rec {
+  pname = "online-judge-verify-helper";
+  version = "5.6.0";
+
+  src = fetchFromGitHub {
+    owner = "online-judge-tools";
+    repo = "verification-helper";
+    rev = "v${version}";
+    hash = "sha256-sBR9/rf8vpDRbRD8HO2VNmxVckXPmPjUih7ogLRFaW8=";
+  };
+
+  patches = [ ./fix-paths.patch ];
+  postPatch = ''
+    substituteInPlace onlinejudge_verify/main.py --subst-var-by git ${git}
+  '';
+
+  propagatedBuildInputs = [
+    colorlog
+    importlab
+    online-judge-tools
+    pyyaml
+    setuptools
+    toml
+  ];
+
+  # Needs internet to run tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A testing framework for snippet libraries used in competitive programming";
+    homepage = "https://github.com/online-judge-tools/verification-helper";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sei40kr ];
+  };
+}
diff --git a/pkgs/tools/misc/online-judge-verify-helper/fix-paths.patch b/pkgs/tools/misc/online-judge-verify-helper/fix-paths.patch
new file mode 100644
index 000000000000..2839c914b9d3
--- /dev/null
+++ b/pkgs/tools/misc/online-judge-verify-helper/fix-paths.patch
@@ -0,0 +1,119 @@
+diff --git a/onlinejudge_verify/main.py b/onlinejudge_verify/main.py
+index d1f139f..7605ee6 100644
+--- a/onlinejudge_verify/main.py
++++ b/onlinejudge_verify/main.py
+@@ -68,8 +68,8 @@ def subcommand_run(paths: List[pathlib.Path], *, timeout: float = 600, tle: floa
+     if does_push:
+         # checkout in advance to push
+         branch = os.environ['GITHUB_REF'][len('refs/heads/'):]
+-        logger.info('$ git checkout %s', branch)
+-        subprocess.check_call(['git', 'checkout', branch])
++        logger.info('$ @git@/bin/git checkout %s', branch)
++        subprocess.check_call(['@git@/bin/git', 'checkout', branch])
+ 
+     # NOTE: the GITHUB_TOKEN expires in 60 minutes (https://help.github.com/en/actions/automating-your-workflow-with-github-actions/authenticating-with-the-github_token#about-the-github_token-secret)
+     # use 10 minutes as timeout for safety; 理由はよく分かってないぽいけど以前 20 分でやって死んだことがあるらしいので
+@@ -95,16 +95,16 @@ def push_timestamp_to_branch() -> None:
+     logger.info('GITHUB_REPOSITORY = %s', os.environ['GITHUB_REPOSITORY'])
+ 
+     # commit and push
+-    subprocess.check_call(['git', 'config', '--global', 'user.name', 'GitHub'])
+-    subprocess.check_call(['git', 'config', '--global', 'user.email', 'noreply@github.com'])
++    subprocess.check_call(['@git@/bin/git', 'config', '--global', 'user.name', 'GitHub'])
++    subprocess.check_call(['@git@/bin/git', 'config', '--global', 'user.email', 'noreply@github.com'])
+     path = onlinejudge_verify.marker.get_verification_marker().json_path
+-    logger.info('$ git add %s && git commit && git push', str(path))
++    logger.info('$ @git@/bin/git add %s && @git@/bin/git commit && @git@/bin/git push', str(path))
+     if path.exists():
+-        subprocess.check_call(['git', 'add', str(path)])
+-    if subprocess.run(['git', 'diff', '--quiet', '--staged'], check=False).returncode:
++        subprocess.check_call(['@git@/bin/git', 'add', str(path)])
++    if subprocess.run(['@git@/bin/git', 'diff', '--quiet', '--staged'], check=False).returncode:
+         message = '[auto-verifier] verify commit {}'.format(os.environ['GITHUB_SHA'])
+-        subprocess.check_call(['git', 'commit', '-m', message])
+-        subprocess.check_call(['git', 'push', url, 'HEAD'])
++        subprocess.check_call(['@git@/bin/git', 'commit', '-m', message])
++        subprocess.check_call(['@git@/bin/git', 'push', url, 'HEAD'])
+ 
+ 
+ def push_documents_to_gh_pages(*, src_dir: pathlib.Path, dst_branch: str = 'gh-pages') -> None:
+@@ -127,13 +127,13 @@ def push_documents_to_gh_pages(*, src_dir: pathlib.Path, dst_branch: str = 'gh-p
+                 src_files[path.relative_to(src_dir)] = fh.read()
+ 
+     # checkout gh-pages
+-    logger.info('$ git checkout %s', dst_branch)
++    logger.info('$ @git@/bin/git checkout %s', dst_branch)
+     subprocess.check_call(['rm', '.verify-helper/.gitignore'])  # required, to remove .gitignore even if it is untracked
+-    subprocess.check_call(['git', 'stash'])
++    subprocess.check_call(['@git@/bin/git', 'stash'])
+     try:
+-        subprocess.check_call(['git', 'checkout', dst_branch])
++        subprocess.check_call(['@git@/bin/git', 'checkout', dst_branch])
+     except subprocess.CalledProcessError:
+-        subprocess.check_call(['git', 'checkout', '--orphan', dst_branch])
++        subprocess.check_call(['@git@/bin/git', 'checkout', '--orphan', dst_branch])
+ 
+     # remove all non-hidden files and write new files
+     logger.info('write files to . on %s', dst_branch)
+@@ -147,14 +147,14 @@ def push_documents_to_gh_pages(*, src_dir: pathlib.Path, dst_branch: str = 'gh-p
+             fh.write(data)
+ 
+     # commit and push
+-    logger.info('$ git add . && git commit && git push')
+-    subprocess.check_call(['git', 'config', '--global', 'user.name', 'GitHub'])
+-    subprocess.check_call(['git', 'config', '--global', 'user.email', 'noreply@github.com'])
+-    subprocess.check_call(['git', 'add', '.'])
+-    if subprocess.run(['git', 'diff', '--quiet', '--staged'], check=False).returncode:
++    logger.info('$ @git@/bin/git add . && @git@/bin/git commit && @git@/bin/git push')
++    subprocess.check_call(['@git@/bin/git', 'config', '--global', 'user.name', 'GitHub'])
++    subprocess.check_call(['@git@/bin/git', 'config', '--global', 'user.email', 'noreply@github.com'])
++    subprocess.check_call(['@git@/bin/git', 'add', '.'])
++    if subprocess.run(['@git@/bin/git', 'diff', '--quiet', '--staged'], check=False).returncode:
+         message = '[auto-verifier] docs commit {}'.format(os.environ['GITHUB_SHA'])
+-        subprocess.check_call(['git', 'commit', '-m', message])
+-        subprocess.check_call(['git', 'push', url, 'HEAD'])
++        subprocess.check_call(['@git@/bin/git', 'commit', '-m', message])
++        subprocess.check_call(['@git@/bin/git', 'push', url, 'HEAD'])
+ 
+ 
+ def subcommand_docs(*, jobs: int = 1) -> None:
+@@ -237,12 +237,12 @@ def _delete_gitignore() -> None:
+ 
+         # checkout the target branch
+         branch = os.environ['GITHUB_REF'][len('refs/heads/'):]
+-        logger.info('$ git checkout %s', branch)
+-        subprocess.check_call(['git', 'checkout', branch])
++        logger.info('$ @git@/bin/git checkout %s', branch)
++        subprocess.check_call(['@git@/bin/git', 'checkout', branch])
+ 
+         # check if .verify-helper/.gitignore exists
+         gitignore_path = pathlib.Path('.verify-helper', '.gitignore')
+-        gitignore_checked_in = (subprocess.run(['git', 'ls-files', '--error-unmatch', str(gitignore_path)], check=False).returncode == 0)
++        gitignore_checked_in = (subprocess.run(['@git@/bin/git', 'ls-files', '--error-unmatch', str(gitignore_path)], check=False).returncode == 0)
+         if not gitignore_checked_in:
+             return
+         logger.warning('file %s exists in this Git repository. It should not be checked in.', str(gitignore_path))
+@@ -254,15 +254,15 @@ def _delete_gitignore() -> None:
+         logger.info('GITHUB_REPOSITORY = %s', os.environ['GITHUB_REPOSITORY'])
+ 
+         # remove .verify-helper/.gitignore
+-        subprocess.check_call(['git', 'config', '--global', 'user.name', 'GitHub'])
+-        subprocess.check_call(['git', 'config', '--global', 'user.email', 'noreply@github.com'])
+-        logger.info('$ git rm --cached %s', str(gitignore_path))
+-        subprocess.check_call(['git', 'rm', '--cached', str(gitignore_path)])
++        subprocess.check_call(['@git@/bin/git', 'config', '--global', 'user.name', 'GitHub'])
++        subprocess.check_call(['@git@/bin/git', 'config', '--global', 'user.email', 'noreply@github.com'])
++        logger.info('$ @git@/bin/git rm --cached %s', str(gitignore_path))
++        subprocess.check_call(['@git@/bin/git', 'rm', '--cached', str(gitignore_path)])
+         message = '[auto-verifier] remove .verify-helper/.gitignore (see https://github.com/online-judge-tools/verification-helper/issues/332)'
+-        logger.info('$ git commit -m ...')
+-        subprocess.check_call(['git', 'commit', '-m', message])
+-        logger.info('$ git push ... HEAD')
+-        subprocess.check_call(['git', 'push', url, 'HEAD'])
++        logger.info('$ @git@/bin/git commit -m ...')
++        subprocess.check_call(['@git@/bin/git', 'commit', '-m', message])
++        logger.info('$ @git@/bin/git push ... HEAD')
++        subprocess.check_call(['@git@/bin/git', 'push', url, 'HEAD'])
+ 
+     except Exception:
+         logger.exception('something wrong in _delete_gitignore(). ignored.')
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0570c33795aa..a52129bf4987 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5155,6 +5155,8 @@ with pkgs;
 
   online-judge-tools = with python3.pkgs; toPythonApplication online-judge-tools;
 
+  online-judge-verify-helper = python3.pkgs.callPackage ../tools/misc/online-judge-verify-helper { };
+
   onnxruntime = callPackage ../development/libraries/onnxruntime {
     protobuf = protobuf3_19;
   };
