From: "Ajeet D'Souza" <98ajeet@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zoxide: remove imports
Date: Wed, 14 Apr 2021 19:52:51 +0000
Message-ID: <119453.patch.1892bc10d0a1@nixpkgs.nixlore.dev>
In-Reply-To: <119453@nixpkgs.nixlore.dev>
References: <119453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119453/commits/1892bc10d0a1fdd75bdbda64075816edc2d51a76
X-GitHub-Login: ajeetdsouza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/zoxide/default.nix | 25 +------------------------
 1 file changed, 1 insertion(+), 24 deletions(-)

diff --git a/pkgs/tools/misc/zoxide/default.nix b/pkgs/tools/misc/zoxide/default.nix
index 5cad350f4982..36f2cbda81b6 100644
--- a/pkgs/tools/misc/zoxide/default.nix
+++ b/pkgs/tools/misc/zoxide/default.nix
@@ -3,15 +3,7 @@
 , fetchFromGitHub
 , rustPlatform
 , withFzf ? true
-, fzf
 , libiconv
-  # checkInputs
-, fish
-, powershell
-, shellcheck
-, shfmt
-, xonsh
-, zsh
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -27,22 +19,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
 
-  # tests are broken on darwin
-  doCheck = !stdenv.isDarwin;
-
-  # fish needs a writable HOME for whatever reason
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
-  checkInputs = [
-    fish
-    powershell
-    shellcheck
-    shfmt
-    xonsh
-    zsh
-  ];
+  doCheck = true;
 
   postPatch = lib.optionalString withFzf ''
     substituteInPlace src/fzf.rs \
