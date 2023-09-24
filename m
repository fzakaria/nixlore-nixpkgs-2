From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] quartus-prime-lite: don't overwrite LD_PRELOAD
Date: Sun, 24 Sep 2023 13:43:55 +0000
Message-ID: <257089.patch.cceca28e1a1e@nixpkgs.nixlore.dev>
In-Reply-To: <257089@nixpkgs.nixlore.dev>
References: <257089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257089/commits/cceca28e1a1e0df71f4a96b3a909b59f8c03eca6
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead, merge the user provided LD_PRELOAD environment variable with
the hardcoded libudev.so.1 entry. User provided libs are loaded first.
---
 pkgs/applications/editors/quartus-prime/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
index ef9164f3228c..8da6cd44ca70 100644
--- a/pkgs/applications/editors/quartus-prime/default.nix
+++ b/pkgs/applications/editors/quartus-prime/default.nix
@@ -90,7 +90,7 @@ in buildFHSEnvChroot rec {
   # we use the name so that quartus can load the 64 bit verson and modelsim can load the 32 bit version
   # https://community.intel.com/t5/Intel-FPGA-Software-Installation/Running-Quartus-Prime-Standard-on-WSL-crashes-in-libudev-so/m-p/1189032
   profile = ''
-    export LD_PRELOAD=libudev.so.0
+    export LD_PRELOAD=''${LD_PRELOAD:+$LD_PRELOAD:}libudev.so.0
   '';
 
   # Run the wrappers directly, instead of going via bash.
