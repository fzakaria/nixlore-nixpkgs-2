From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/61] flashlight: fix distributed
Date: Mon, 30 Jan 2023 10:02:16 +0000
Message-ID: <213532.patch.3dd908ee9076@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/3dd908ee907603ef5d75da21aeaf78ca747d5d25
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/flashlight/0_3.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/science/math/flashlight/0_3.nix b/pkgs/development/libraries/science/math/flashlight/0_3.nix
index 0e86a7efdbdc..3ffded52ec58 100644
--- a/pkgs/development/libraries/science/math/flashlight/0_3.nix
+++ b/pkgs/development/libraries/science/math/flashlight/0_3.nix
@@ -48,6 +48,10 @@ stdenv.mkDerivation rec {
     ("-DFL_BUILD_DISTRIBUTED=" + (if distributedOption then "ON" else "OFF"))
     # offline build
     "-DFL_BUILD_STANDALONE=OFF"
+    ("-DUSE_GLOO=" + (if (backendOption == "CPU" && distributedOption) then "ON" else "OFF"))
+    ("-DUSE_NCCL=" + (if (backendOption == "GPU" && distributedOption) then "ON" else "OFF"))
+    # -DUSE_STATIC_CUDNN=OFF
+    #
   ];
 
   buildInputs = [
