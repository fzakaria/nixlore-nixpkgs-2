From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lightning: mark as broken on Darwin
Date: Mon, 19 Dec 2022 02:07:45 +0000
Message-ID: <206797.patch.f26977c50d46@nixpkgs.nixlore.dev>
In-Reply-To: <206797@nixpkgs.nixlore.dev>
References: <206797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206797/commits/f26977c50d4675a73e09f25ab439376bb89a6ff1
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/lightning/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/lightning/default.nix b/pkgs/development/libraries/lightning/default.nix
index 8bfd67d05822..44b58a9d81c8 100644
--- a/pkgs/development/libraries/lightning/default.nix
+++ b/pkgs/development/libraries/lightning/default.nix
@@ -29,5 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [ AndersonTorres ];
     license = licenses.lgpl3Plus;
     platforms = platforms.unix;
+    broken = stdenv.isDarwin; # failing tests
   };
 })
