From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix shell completions for poetry
Date: Fri, 18 Mar 2022 15:26:06 +0000
Message-ID: <164723.patch.0cf5f774bff9@nixpkgs.nixlore.dev>
In-Reply-To: <164723@nixpkgs.nixlore.dev>
References: <164723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164723/commits/0cf5f774bff9ea14837c07fd980867fa53af346f
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../poetry2nix/pkgs/poetry/default.nix           | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/default.nix
index 8e52d7387c40..8f0e7058830b 100644
--- a/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/default.nix
+++ b/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/default.nix
@@ -5,6 +5,7 @@
 , projectDir ? ./.
 , pyproject ? projectDir + "/pyproject.toml"
 , poetrylock ? projectDir + "/poetry.lock"
+, installShellFiles
 }:
 
 
@@ -27,18 +28,21 @@ poetry2nix.mkPoetryApplication {
     done
   '';
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   postInstall = ''
     # Figure out the location of poetry.core
     # As poetry.core is using the same root import name as the poetry package and the python module system wont look for the root
     # in the separate second location we need to link poetry.core to poetry
     ln -s $(python -c 'import poetry.core; import os.path; print(os.path.dirname(poetry.core.__file__))') $out/${python.sitePackages}/poetry/core
 
-    mkdir -p "$out/share/bash-completion/completions"
-    "$out/bin/poetry" completions bash > "$out/share/bash-completion/completions/poetry"
-    mkdir -p "$out/share/zsh/vendor-completions"
-    "$out/bin/poetry" completions zsh > "$out/share/zsh/vendor-completions/_poetry"
-    mkdir -p "$out/share/fish/vendor_completions.d"
-    "$out/bin/poetry" completions fish > "$out/share/fish/vendor_completions.d/poetry.fish"
+    # Completions
+    installShellCompletion --cmd poetry \
+      --bash <($out/bin/poetry completions bash) \
+      --fish <($out/bin/poetry completions fish) \
+      --zsh <($out/bin/poetry completions zsh) \
   '';
 
   # Propagating dependencies leads to issues downstream
