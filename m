From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/misc/gpu-burn/default.nix
Date: Wed, 14 Jul 2021 09:38:42 +0000
Message-ID: <130159.patch.49f3d95f4331@nixpkgs.nixlore.dev>
In-Reply-To: <130159@nixpkgs.nixlore.dev>
References: <130159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130159/commits/49f3d95f43311425adb8e5b95e1115781967fcf8
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gpu-burn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/gpu-burn/default.nix b/pkgs/applications/misc/gpu-burn/default.nix
index e4bfb8cff51b..ad11b734762e 100644
--- a/pkgs/applications/misc/gpu-burn/default.nix
+++ b/pkgs/applications/misc/gpu-burn/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-x+kta81Z08PsBgbf+fzRTXhNXUPBd5w8bST/T5nNiQA=";
   };
 
-  postPhase = ''
+  postPatch = ''
     substituteInPlace gpu_burn-drv.cpp \
       --replace "const char *kernelFile = \"compare.ptx\";" \
                 "const char *kernelFile = \"$out/share/compare.ptx\";"
