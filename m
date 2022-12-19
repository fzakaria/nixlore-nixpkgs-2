From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] syncstorage-rs: make linux-only
Date: Mon, 19 Dec 2022 11:39:29 +0000
Message-ID: <206846.patch.a861573094ed@nixpkgs.nixlore.dev>
In-Reply-To: <206846@nixpkgs.nixlore.dev>
References: <206846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206846/commits/a861573094edeb287e985569b801b4db9395fc9d
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doesn't build on darwin, and apparently never has.
---
 pkgs/servers/syncstorage-rs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/syncstorage-rs/default.nix b/pkgs/servers/syncstorage-rs/default.nix
index 3c8e0f4caea0..359dbfb5979d 100644
--- a/pkgs/servers/syncstorage-rs/default.nix
+++ b/pkgs/servers/syncstorage-rs/default.nix
@@ -59,5 +59,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/mozilla-services/syncstorage-rs";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ pennae ];
+    platforms = lib.platforms.linux;
   };
 }
