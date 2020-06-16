From: "Leon Schuermann" <leon@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] tpm2-tss: enable parallel building
Date: Tue, 16 Jun 2020 11:25:14 +0000
Message-ID: <90599.patch.b49e76b30a68@nixpkgs.nixlore.dev>
In-Reply-To: <90599@nixpkgs.nixlore.dev>
References: <90599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90599/commits/b49e76b30a68947b4cb7a7c75e1a98de24c3cda2
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tpm2-tss/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
index 5a62c8e45ecd..a242484e8976 100644
--- a/pkgs/development/libraries/tpm2-tss/default.nix
+++ b/pkgs/development/libraries/tpm2-tss/default.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation rec {
     cmocka uthash
   ];
 
+  enableParallelBuilding = true;
+
   postPatch = "patchShebangs script";
 
   configureFlags = [
