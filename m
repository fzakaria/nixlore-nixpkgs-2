From: "root" <root@dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Remove header-only dependency tl-expected from nativeBuildInputs
Date: Wed, 15 Feb 2023 02:34:35 +0000
Message-ID: <216422.patch.348bb21637b4@nixpkgs.nixlore.dev>
In-Reply-To: <216422@nixpkgs.nixlore.dev>
References: <216422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216422/commits/348bb21637b4f45b53a1913d0f2d0a11fe1e42cd
X-GitHub-Login: teor2345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/zcash/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
index 4bd0ea9bed38..4f78328b2e29 100644
--- a/pkgs/applications/blockchains/zcash/default.nix
+++ b/pkgs/applications/blockchains/zcash/default.nix
@@ -22,13 +22,14 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } rec {
 
   cargoHash = "sha256-/KBgUrvxfGlbY+9XVYASwYZUxbhW5q43NTBsvUZSkuo=";
 
-  nativeBuildInputs = [ autoreconfHook cargo cxx-rs git hexdump makeWrapper pkg-config tl-expected ];
+  nativeBuildInputs = [ autoreconfHook cargo cxx-rs git hexdump makeWrapper pkg-config ];
 
   buildInputs = [
     boost180
     db62
     libevent
     libsodium
+    tl-expected
     utf8cpp
     zeromq
   ] ++ lib.optionals stdenv.isDarwin [
