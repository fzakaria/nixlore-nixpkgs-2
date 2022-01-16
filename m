From: "sudosubin" <sudosubin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pipenv: add pipenv shell completions
Date: Sun, 16 Jan 2022 13:47:11 +0000
Message-ID: <155216.patch.d32d994cc195@nixpkgs.nixlore.dev>
In-Reply-To: <155216@nixpkgs.nixlore.dev>
References: <155216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155216/commits/d32d994cc195858ec6569011a642d29350241edc
X-GitHub-Login: sudosubin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pipenv/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
index 1c09bb502a23..c9590c7fa5ee 100644
--- a/pkgs/development/tools/pipenv/default.nix
+++ b/pkgs/development/tools/pipenv/default.nix
@@ -38,6 +38,17 @@ in buildPythonApplication rec {
 
   propagatedBuildInputs = runtimeDeps python3.pkgs;
 
+  postInstall = ''
+    mkdir -p "$out/share/bash-completion/completions"
+    _PIPENV_COMPLETE=bash_source "$out/bin/pipenv" > "$out/share/bash-completion/completions/pipenv"
+
+    mkdir -p "$out/share/zsh/vendor-completions"
+    _PIPENV_COMPLETE=zsh_source "$out/bin/pipenv" > "$out/share/zsh/vendor-completions/_pipenv"
+
+    mkdir -p "$out/share/fish/vendor_completions.d"
+    _PIPENV_COMPLETE=fish_source "$out/bin/pipenv" > "$out/share/fish/vendor_completions.d/pipenv.fish"
+  '';
+
   doCheck = true;
   checkPhase = ''
     export HOME=$(mktemp -d)
