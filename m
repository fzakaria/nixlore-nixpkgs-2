From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gossip: Remove buildPhase overwrite
Date: Wed, 06 Sep 2023 21:30:40 +0000
Message-ID: <253717.patch.b06dc391a184@nixpkgs.nixlore.dev>
In-Reply-To: <253717@nixpkgs.nixlore.dev>
References: <253717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253717/commits/b06dc391a18432884bd14c3398961611749f70d2
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../networking/instant-messengers/gossip/default.nix      | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/gossip/default.nix b/pkgs/applications/networking/instant-messengers/gossip/default.nix
index 59e82bd10c25..22b8dd20c822 100644
--- a/pkgs/applications/networking/instant-messengers/gossip/default.nix
+++ b/pkgs/applications/networking/instant-messengers/gossip/default.nix
@@ -51,14 +51,6 @@ rustPlatform.buildRustPackage rec {
     export CARGO_TARGET_DIR=target
   '';
 
-  buildPhase = ''
-    runHook preBuild
-
-    cargo build --release --all-features
-
-    runHook postBuild
-  '';
-
   buildInputs = [
     ffmpeg
     openssl
