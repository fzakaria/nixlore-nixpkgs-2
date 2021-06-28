From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chia: unbreak
Date: Mon, 28 Jun 2021 10:57:08 +0000
Message-ID: <128493.patch.ee2d49cf50d0@nixpkgs.nixlore.dev>
In-Reply-To: <128493@nixpkgs.nixlore.dev>
References: <128493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128493/commits/ee2d49cf50d0a26f9caa71c962c0be11b6b5472a
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/chia/default.nix       |  6 +++---
 .../applications/blockchains/chia/dependencies.patch | 12 +++++++++++-
 pkgs/top-level/python-packages.nix                   |  2 ++
 3 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/blockchains/chia/default.nix b/pkgs/applications/blockchains/chia/default.nix
index 7b85a242effa..bdb7d37f9de8 100644
--- a/pkgs/applications/blockchains/chia/default.nix
+++ b/pkgs/applications/blockchains/chia/default.nix
@@ -16,14 +16,14 @@ python3Packages.buildPythonApplication rec {
   };
 
   patches = [
-    # tweak version requirements to what's available in Nixpkgs
-    ./dependencies.patch
     # Allow later websockets release, https://github.com/Chia-Network/chia-blockchain/pull/6304
     (fetchpatch {
       name = "later-websockets.patch";
       url = "https://github.com/Chia-Network/chia-blockchain/commit/a188f161bf15a30e8e2efc5eec824e53e2a98a5b.patch";
       sha256 = "1s5qjhd4kmi28z6ni7pc5n09czxvh8qnbwmnqsmms7cpw700g78s";
     })
+    # tweak version requirements to what's available in Nixpkgs
+    ./dependencies.patch
   ];
 
   nativeBuildInputs = [
@@ -41,7 +41,7 @@ python3Packages.buildPythonApplication rec {
     chiapos
     chiavdf
     chiabip158
-    click
+    click_7
     clvm
     clvm-rs
     clvm-tools
diff --git a/pkgs/applications/blockchains/chia/dependencies.patch b/pkgs/applications/blockchains/chia/dependencies.patch
index d9575d1d392c..c7c7525d44ae 100644
--- a/pkgs/applications/blockchains/chia/dependencies.patch
+++ b/pkgs/applications/blockchains/chia/dependencies.patch
@@ -1,5 +1,5 @@
 diff --git a/setup.py b/setup.py
-index c5cf95db..b783a9e6 100644
+index f17adb11..45a8f714 100644
 --- a/setup.py
 +++ b/setup.py
 @@ -8,7 +8,7 @@ dependencies = [
@@ -11,3 +11,13 @@ index c5cf95db..b783a9e6 100644
      "aiosqlite==0.17.0",  # asyncio wrapper for sqlite, to store blocks
      "bitstring==3.1.7",  # Binary data management library
      "colorlog==5.0.1",  # Adds color to logs
+@@ -20,7 +20,7 @@ dependencies = [
+     #  See https://github.com/frispete/keyrings.cryptfile/issues/15
+     "PyYAML==5.4.1",  # Used for config file format
+     "setproctitle==1.2.2",  # Gives the chia processes readable names
+-    "sortedcontainers==2.3.0",  # For maintaining sorted mempools
++    "sortedcontainers==2.4.0",  # For maintaining sorted mempools
+     "websockets==9.1",  # For use in wallet RPC and electron UI
+     "click==7.1.2",  # For the CLI
+     "dnspython==2.1.0",  # Query DNS seeds
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4225ab4e0a7e..b8b8458220fa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1457,6 +1457,8 @@ in {
 
   click = callPackage ../development/python-modules/click { };
 
+  click_7 = callPackage ../development/python-modules/click/7.nix { };
+
   clickclick = callPackage ../development/python-modules/clickclick { };
 
   click-completion = callPackage ../development/python-modules/click-completion { };
