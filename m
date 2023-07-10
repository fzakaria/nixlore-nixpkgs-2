From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] txr: mark as broken on Apple Intel
Date: Mon, 10 Jul 2023 03:28:34 +0000
Message-ID: <242583.patch.f635f4d32bbb@nixpkgs.nixlore.dev>
In-Reply-To: <242583@nixpkgs.nixlore.dev>
References: <242583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242583/commits/f635f4d32bbb26fb902e8a35561f144436540e5c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because ofborg fails to check it.
---
 pkgs/tools/text/txr/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/text/txr/default.nix b/pkgs/tools/text/txr/default.nix
index 17f351247909..2b9c306406a8 100644
--- a/pkgs/tools/text/txr/default.nix
+++ b/pkgs/tools/text/txr/default.nix
@@ -69,5 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ AndersonTorres dtzWill ];
     platforms = lib.platforms.all;
+    broken = stdenv.isDarwin && stdenv.isx86_64; # ofborg fails while testing
   };
 })
