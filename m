From: "teor" <teor@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Put tl-expected header-only dependency in nativeBuildInputs
Date: Wed, 15 Feb 2023 02:34:33 +0000
Message-ID: <216422.patch.46f12a6207fb@nixpkgs.nixlore.dev>
In-Reply-To: <216422@nixpkgs.nixlore.dev>
References: <216422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216422/commits/46f12a6207fb035616ee3ea9d48e99d237d70fd5
X-GitHub-Login: teor2345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/zcash/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
index 4f78328b2e29..4bd0ea9bed38 100644
--- a/pkgs/applications/blockchains/zcash/default.nix
+++ b/pkgs/applications/blockchains/zcash/default.nix
@@ -22,14 +22,13 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } rec {
 
   cargoHash = "sha256-/KBgUrvxfGlbY+9XVYASwYZUxbhW5q43NTBsvUZSkuo=";
 
-  nativeBuildInputs = [ autoreconfHook cargo cxx-rs git hexdump makeWrapper pkg-config ];
+  nativeBuildInputs = [ autoreconfHook cargo cxx-rs git hexdump makeWrapper pkg-config tl-expected ];
 
   buildInputs = [
     boost180
     db62
     libevent
     libsodium
-    tl-expected
     utf8cpp
     zeromq
   ] ++ lib.optionals stdenv.isDarwin [
