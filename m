From: "Yueh-Shun Li" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] root: specify separateDebugInfo = true for all pltforms
Date: Fri, 17 Feb 2023 20:33:45 +0000
Message-ID: <216864.patch.b96226578e84@nixpkgs.nixlore.dev>
In-Reply-To: <216864@nixpkgs.nixlore.dev>
References: <216864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216864/commits/b96226578e8454f2db2b80bb4847bebd748a3857
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/root/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
index e38bb2ec8fdd..a33af5795108 100644
--- a/pkgs/applications/science/misc/root/default.nix
+++ b/pkgs/applications/science/misc/root/default.nix
@@ -265,9 +265,10 @@ stdenv.mkDerivation rec {
   # add the outPath of root.debug into NIX_DEBUG_INFO_DIRS (in PATH-like format)
   # and make sure that gdb from Nixpkgs can be found in PATH.
   #
-  # Building with debug info and separating them is not supported on all systems
-  # e.g. Darwin fails to support it (#203380)
-  separateDebugInfo = stdenv.hostPlatform.isLinux;
+  # Darwin currently fails to support it (#203380)
+  # we set it to true hoping to benefit from the future fix.
+  # Before that, please make sure if root.debug exists before using it.
+  separateDebugInfo = true;
 
   setupHook = ./setup-hook.sh;
 
