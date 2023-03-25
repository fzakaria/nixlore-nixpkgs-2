From: "Dmitry Bogatov" <serenity@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] passphrase2pgp: enable automatic update script
Date: Sat, 25 Mar 2023 18:29:54 +0000
Message-ID: <223114.patch.38f14801baf1@nixpkgs.nixlore.dev>
In-Reply-To: <223114@nixpkgs.nixlore.dev>
References: <223114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223114/commits/38f14801baf102057abb6aecca212554c2a60971
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/passphrase2pgp/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/passphrase2pgp/default.nix b/pkgs/tools/security/passphrase2pgp/default.nix
index 7efb9d0bb18d..6f86db9c5b5e 100644
--- a/pkgs/tools/security/passphrase2pgp/default.nix
+++ b/pkgs/tools/security/passphrase2pgp/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, nix-update-script }:
 
 buildGoModule rec {
   pname = "passphrase2pgp";
@@ -18,6 +18,8 @@ buildGoModule rec {
     cp README.md $out/share/doc/$name
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Predictable, passphrase-based PGP key generator";
     homepage = "https://github.com/skeeto/passphrase2pgp";
