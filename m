From: "Raphael Megzari" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lemmy: cosmetic fixes
Date: Fri, 09 Jul 2021 07:26:45 +0000
Message-ID: <129723.patch.85b0c63ef2d9@nixpkgs.nixlore.dev>
In-Reply-To: <129723@nixpkgs.nixlore.dev>
References: <129723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129723/commits/85b0c63ef2d94a8c3833799b280105a1e9a56b55
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

change rev to version
formatting change on buildInputs

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/web-apps/lemmy/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/lemmy/default.nix b/pkgs/servers/web-apps/lemmy/default.nix
index 3f59e7f9dd3f..e9b6eb116290 100644
--- a/pkgs/servers/web-apps/lemmy/default.nix
+++ b/pkgs/servers/web-apps/lemmy/default.nix
@@ -15,13 +15,14 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "LemmyNet";
     repo = "lemmy";
-    rev = "3022c00a0bcd421f9732bd307fce804387268b59";
+    rev = version;
     sha256 = "sha256-wDRBeAYjPpAd3DL99fH4Yng994hGmAmxlBqzOeXTP88=";
   };
 
   cargoSha256 = "sha256-7wF5mUjSeJvCNLZcR6XB31RX2RLOOEyTGpOQxg+NcWk=";
 
-  buildInputs = [ postgresql ] ++ lib.optionals stdenv.isDarwin [ libiconv Security ];
+  buildInputs = [ postgresql ]
+    ++ lib.optionals stdenv.isDarwin [ libiconv Security ];
 
   # Using OPENSSL_NO_VENDOR is not an option on darwin
   # As of version 0.10.35 rust-openssl looks for openssl on darwin
