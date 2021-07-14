From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Wed, 14 Jul 2021 09:38:41 +0000
Message-ID: <130159.patch.491db016a2e3@nixpkgs.nixlore.dev>
In-Reply-To: <130159@nixpkgs.nixlore.dev>
References: <130159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130159/commits/491db016a2e374a75fbfd882e4818dd9952b1a94
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gpu-burn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/gpu-burn/default.nix b/pkgs/applications/misc/gpu-burn/default.nix
index 05c628802901..e4bfb8cff51b 100644
--- a/pkgs/applications/misc/gpu-burn/default.nix
+++ b/pkgs/applications/misc/gpu-burn/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "gpu-burn";
-  version = "2021-04-29";
+  version = "unstable-2021-04-29";
 
   src = fetchFromGitHub {
     owner = "wilicc";
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-x+kta81Z08PsBgbf+fzRTXhNXUPBd5w8bST/T5nNiQA=";
   };
 
-  patchPhase = ''
+  postPhase = ''
     substituteInPlace gpu_burn-drv.cpp \
       --replace "const char *kernelFile = \"compare.ptx\";" \
                 "const char *kernelFile = \"$out/share/compare.ptx\";"
