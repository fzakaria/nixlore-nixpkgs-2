From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] quartus-prime-lite: eliminate two unneeded execve syscalls
Date: Sun, 24 Sep 2023 13:43:54 +0000
Message-ID: <257089.patch.f7d59bb1fbef@nixpkgs.nixlore.dev>
In-Reply-To: <257089@nixpkgs.nixlore.dev>
References: <257089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257089/commits/f7d59bb1fbefe591f56fb516b62c9b6419a03f8d
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Set LD_PRELOAD in the profile snippet to eliminate one execve() for `env`.
* Set runScript to "" to eliminate one execve() for bash.
---
 pkgs/applications/editors/quartus-prime/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
index 1ec9d3588979..ef9164f3228c 100644
--- a/pkgs/applications/editors/quartus-prime/default.nix
+++ b/pkgs/applications/editors/quartus-prime/default.nix
@@ -89,7 +89,10 @@ in buildFHSEnvChroot rec {
   # (a similiar fix involving LD_PRELOADing tcmalloc did not solve the issue in my situation)
   # we use the name so that quartus can load the 64 bit verson and modelsim can load the 32 bit version
   # https://community.intel.com/t5/Intel-FPGA-Software-Installation/Running-Quartus-Prime-Standard-on-WSL-crashes-in-libudev-so/m-p/1189032
-  runScript = writeScript "${name}-wrapper" ''
-    exec env LD_PRELOAD=libudev.so.0 "$@"
+  profile = ''
+    export LD_PRELOAD=libudev.so.0
   '';
+
+  # Run the wrappers directly, instead of going via bash.
+  runScript = "";
 }
