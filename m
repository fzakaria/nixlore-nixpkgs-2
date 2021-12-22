From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] fldigi: Mark broken on x86_64-darwin
Date: Wed, 22 Dec 2021 16:29:01 +0000
Message-ID: <151782.patch.95dc917f68c5@nixpkgs.nixlore.dev>
In-Reply-To: <151782@nixpkgs.nixlore.dev>
References: <151782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151782/commits/95dc917f68c5a97acaec5ceb01b7396d4c7cb2b2
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build hasn't succeeded on Hydra for awhile.
---
 pkgs/applications/radio/fldigi/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/radio/fldigi/default.nix b/pkgs/applications/radio/fldigi/default.nix
index 8650cf59613a..4b33d331f5b6 100644
--- a/pkgs/applications/radio/fldigi/default.nix
+++ b/pkgs/applications/radio/fldigi/default.nix
@@ -47,5 +47,8 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ relrod ftrvxmtrx ];
     platforms = platforms.unix;
+    # unable to execute command: posix_spawn failed: Argument list too long
+    # Builds fine on aarch64-darwin
+    broken = stdenv.system == "x86_64-darwin";
   };
 }
