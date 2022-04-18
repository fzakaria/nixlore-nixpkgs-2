From: "Klemens Nanni" <klemens@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh: Avoid absoloute executable paths in gitconfig
Date: Mon, 18 Apr 2022 02:52:33 +0000
Message-ID: <169154.patch.08ef5a5627b5@nixpkgs.nixlore.dev>
In-Reply-To: <169154@nixpkgs.nixlore.dev>
References: <169154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169154/commits/08ef5a5627b59b8aad1429eaf6ebbfc23b8cac62
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gh auth login` may install credential helpers using absoloute store
paths (see cli/cli@98f1f5ec0d570a1b89cfe249cc6fff37dc6d7ab1 introducing
this behaviour).

Replace the path with "gh" to rely on `PATH` lookup instead and thus
keep working across `gh` nix updates.

Fixes #169115.
---
 .../gh/avoid-absoloute-executable-path.patch          | 11 +++++++++++
 .../version-management/git-and-tools/gh/default.nix   |  4 ++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/applications/version-management/git-and-tools/gh/avoid-absoloute-executable-path.patch

diff --git a/pkgs/applications/version-management/git-and-tools/gh/avoid-absoloute-executable-path.patch b/pkgs/applications/version-management/git-and-tools/gh/avoid-absoloute-executable-path.patch
new file mode 100644
index 000000000000..646a3ee6adb0
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/gh/avoid-absoloute-executable-path.patch
@@ -0,0 +1,11 @@
+--- a/pkg/cmd/auth/shared/git_credential.go
++++ b/pkg/cmd/auth/shared/git_credential.go
+@@ -93,7 +93,7 @@ func (flow *GitCredentialFlow) gitCredentialSetup(hostname, username, password s
+ 			configureCmd, err := git.GitCommand(
+ 				"config", "--global", "--add",
+ 				credHelperKey,
+-				fmt.Sprintf("!%s auth git-credential", shellQuote(flow.Executable)),
++				"!gh auth git-credential",
+ 			)
+ 			if err != nil {
+ 				configErr = err
diff --git a/pkgs/applications/version-management/git-and-tools/gh/default.nix b/pkgs/applications/version-management/git-and-tools/gh/default.nix
index 7e9b6e006509..742f463ee8f6 100644
--- a/pkgs/applications/version-management/git-and-tools/gh/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/gh/default.nix
@@ -11,6 +11,10 @@ buildGoModule rec {
     sha256 = "sha256-oPLnc3Fv8oGbfQMujcVIwKJrQ3vCV9yIB4rUtjeVOV0=";
   };
 
+  patches = [
+    ./avoid-absoloute-executable-path.patch
+  ];
+
   vendorSha256 = "sha256-YLkNua0Pz0gVIYnWOzOlV5RuLBaoZ4l7l1Pf4QIfUVQ=";
 
   nativeBuildInputs = [ installShellFiles ];
