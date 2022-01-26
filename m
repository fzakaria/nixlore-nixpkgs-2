From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] roc-toolkit: guard optional libraries in buildInputs with their flags
Date: Wed, 26 Jan 2022 19:27:03 +0000
Message-ID: <156892.patch.b3d8242df379@nixpkgs.nixlore.dev>
In-Reply-To: <156892@nixpkgs.nixlore.dev>
References: <156892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156892/commits/b3d8242df379ee6f5c5cb7220c80656e56e290db
X-GitHub-Login: chaoticryptidz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/audio/roc-toolkit/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/audio/roc-toolkit/default.nix b/pkgs/development/libraries/audio/roc-toolkit/default.nix
index 98c088ed5495..a155ba0d3e23 100644
--- a/pkgs/development/libraries/audio/roc-toolkit/default.nix
+++ b/pkgs/development/libraries/audio/roc-toolkit/default.nix
@@ -34,10 +34,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libuv
-    libunwind
-    openfec
-    libpulseaudio
-  ];
+  ] ++ lib.optional openfecSupport openfec
+    ++ lib.optional libunwindSupport libunwind
+    ++ lib.optional pulseaudioSupport libpulseaudio;
 
   sconsFlags =
     [ "--build=${stdenv.buildPlatform.config}"
