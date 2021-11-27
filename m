From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nextpnr: fix nixfmt#81 bug
Date: Sat, 27 Nov 2021 16:33:39 +0000
Message-ID: <147608.patch.047adf511ec4@nixpkgs.nixlore.dev>
In-Reply-To: <147608@nixpkgs.nixlore.dev>
References: <147608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147608/commits/047adf511ec486bf67c02b64e7f59d0f6fb38053
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/nextpnr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/nextpnr/default.nix b/pkgs/development/compilers/nextpnr/default.nix
index 8e6d7609fda0..d64426e61bc1 100644
--- a/pkgs/development/compilers/nextpnr/default.nix
+++ b/pkgs/development/compilers/nextpnr/default.nix
@@ -54,7 +54,7 @@ in stdenv.mkDerivation rec {
   patchPhase = with builtins; ''
     # use PyPy for icestorm if enabled
     substituteInPlace ./ice40/CMakeLists.txt \
-      --replace '''${PYTHON_EXECUTABLE}' '${icestorm.pythonInterp}'
+      --replace ''\'''${PYTHON_EXECUTABLE}' '${icestorm.pythonInterp}'
   '';
 
   preBuild = ''
