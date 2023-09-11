From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] svt-av1: enable link-time-optimization
Date: Mon, 11 Sep 2023 21:14:45 +0000
Message-ID: <254629.patch.66f97d6c65ee@nixpkgs.nixlore.dev>
In-Reply-To: <254629@nixpkgs.nixlore.dev>
References: <254629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254629/commits/66f97d6c65eebb64d895f70294c65f745a6f2c1f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/video/svt-av1/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/video/svt-av1/default.nix b/pkgs/tools/video/svt-av1/default.nix
index 8cf9dc849896..0d381f6e070c 100644
--- a/pkgs/tools/video/svt-av1/default.nix
+++ b/pkgs/tools/video/svt-av1/default.nix
@@ -22,6 +22,10 @@ stdenv.mkDerivation (finalAttrs: {
     nasm
   ];
 
+  cmakeFlags = [
+    "-DSVT_AV1_LTO=ON"
+  ];
+
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
   };
