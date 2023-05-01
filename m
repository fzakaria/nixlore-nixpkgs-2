From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] heroic: Remove openssl_1_1 from FHS env
Date: Mon, 01 May 2023 20:03:38 +0000
Message-ID: <229355.patch.f72a90f45b5c@nixpkgs.nixlore.dev>
In-Reply-To: <229355@nixpkgs.nixlore.dev>
References: <229355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229355/commits/f72a90f45b5cba923f7c64c84ea97bcccc52a085
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openssl_1_1 is about to be marked insecure.  As this is not a hard
dependency of Heroic or Wine-GE, just drop it.

Addresses #210452.
---
 pkgs/games/heroic/fhsenv.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/heroic/fhsenv.nix b/pkgs/games/heroic/fhsenv.nix
index ecdbe749e396..920f88411fc8 100644
--- a/pkgs/games/heroic/fhsenv.nix
+++ b/pkgs/games/heroic/fhsenv.nix
@@ -100,7 +100,6 @@ buildFHSEnv {
     openal
     openldap
     openssl
-    openssl_1_1
     pango
     pipewire
     samba4
