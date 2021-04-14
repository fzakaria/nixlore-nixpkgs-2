From: "Ajeet D'Souza" <98ajeet@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove doCheck
Date: Wed, 14 Apr 2021 19:52:53 +0000
Message-ID: <119453.patch.4b667f7e34de@nixpkgs.nixlore.dev>
In-Reply-To: <119453@nixpkgs.nixlore.dev>
References: <119453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119453/commits/4b667f7e34de32d24d3b37fbed6c00502ab76e40
X-GitHub-Login: ajeetdsouza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/zoxide/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/misc/zoxide/default.nix b/pkgs/tools/misc/zoxide/default.nix
index 05fe94e1f0cd..a454a73384b5 100644
--- a/pkgs/tools/misc/zoxide/default.nix
+++ b/pkgs/tools/misc/zoxide/default.nix
@@ -20,8 +20,6 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
 
-  doCheck = true;
-
   postPatch = lib.optionalString withFzf ''
     substituteInPlace src/fzf.rs \
       --replace '"fzf"' '"${fzf}/bin/fzf"'
