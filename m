From: "Infinidoge" <infinidoge@doge-inc.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dotnet: package v7.0
Date: Tue, 19 Apr 2022 23:03:43 +0000
Message-ID: <169371.patch.f70d2e086364@nixpkgs.nixlore.dev>
In-Reply-To: <169371@nixpkgs.nixlore.dev>
References: <169371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169371/commits/f70d2e0863647f352d5f9094ee02388f90f01177
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/default.nix | 67 +++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index 6ae8240c7f03..88971d954634 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -196,4 +196,71 @@ rec {
       };
     };
   };
+
+  # v7.0 (preview)
+  aspnetcore_7_0 = buildAspNetCore {
+    version = "7.0.0-preview.3.22178.4";
+    srcs = {
+      x86_64-linux = {
+        url     = "https://download.visualstudio.microsoft.com/download/pr/b0969eb7-374a-4da7-aa38-7a72097ff999/2d8f7deacf60ed4c1cbc25972e59dc41/aspnetcore-runtime-7.0.0-preview.3.22178.4-linux-x64.tar.gz";
+        sha512  = "718799d77533e5e486e10ed2f61b05bb81414230402ecb9188be57969a4e3924913661262f9f69b19872f7317125edf8a5b955aa85ff23f078cf55c6f8b496ed";
+      };
+      aarch64-linux = {
+        url     = "https://download.visualstudio.microsoft.com/download/pr/ed4313d0-082c-42aa-a91e-3ce011c5ee34/8c435bbf48e70a823d95594cc556583f/aspnetcore-runtime-7.0.0-preview.3.22178.4-linux-arm64.tar.gz";
+        sha512  = "be6af7b0d591dc77bc479f315a96bfbeab3dc86edc7ff7227d7da5268bde0820f7fca11e7085c50851040330eced245af5cb23cf77057a996b7cc25e489e7a8a";
+      };
+      x86_64-darwin = {
+        url     = "https://download.visualstudio.microsoft.com/download/pr/88603c65-e646-47a0-9f7a-ac2b2cc49763/60955db63765e7dce435ddbc620454c4/aspnetcore-runtime-7.0.0-preview.3.22178.4-osx-x64.tar.gz";
+        sha512  = "8fad23ff1e212f7e58cc62b2d44ff0fead60d6f24b8e22ac41e2a52c1410529f118f696f1aa9576c4d97579733819d939c2cbb89c8c2f76a9b65fbbb84e88ddd";
+      };
+      aarch64-darwin = {
+        url     = "https://download.visualstudio.microsoft.com/download/pr/c5c8a356-7f7a-4e5e-b75f-9585a91ed80d/b52e918ad18aafed9e9048aac49321d6/aspnetcore-runtime-7.0.0-preview.3.22178.4-osx-arm64.tar.gz";
+        sha512  = "25dcfd7142cf88e503285ace24a78e21f24a2d8ac4a633c61e4dcdf92da083a522908e6d931de7e05b17ff72a9eaa629494549bd8dcfa43cf65149f0c2e7ab44";
+      };
+    };
+  };
+
+  runtime_7_0 = buildNetRuntime {
+    version = "7.0.0-preview.3.22175.4";
+    srcs = {
+      x86_64-linux = {
+        url     = "https://download.visualstudio.microsoft.com/download/pr/aab94125-9a06-4279-ade7-f927bd3e9c2a/6ed081538ba5b98c06f3b864952f71a3/dotnet-runtime-7.0.0-preview.3.22175.4-linux-x64.tar.gz";
+        sha512  = "f4546f7cc56ff30b9b0f63d9430caa88123ce40cc13b3238b3602e75c4f648c1face2d63414f5da2e1abd13046c84f2ec0dfd6dc84d09c26d8cd1641c7a40030";
+      };
+      aarch64-linux = {
+        url     = "https://download.visualstudio.microsoft.com/download/pr/3383e33d-f5d3-4d10-8d55-87b6d7c16469/466a44df179ef1f9b7921812e272bb21/dotnet-runtime-7.0.0-preview.3.22175.4-linux-arm64.tar.gz";
+        sha512  = "bbb77d2e3d780cc67a02231b64b706811729a682864d335a2fbcb1995bfbfecd23947d0c5149b6ba3d0c848566a3443c79cd62c9fcc68459f19bcf1b2efb402f";
+      };
+      x86_64-darwin = {
+        url     = "https://download.visualstudio.microsoft.com/download/pr/36699776-0298-4fca-8c9a-c16628eb3587/974037fad4386e9a162f7ebfb7029b0f/dotnet-runtime-7.0.0-preview.3.22175.4-osx-x64.tar.gz";
+        sha512  = "b641a6c8484e9356aa0b987da42f0453063ffc2cd22b27a5da4ea24d66a01a1ccec3cce57aab73d837822ae39dfad905a9cff252ba8118a09ca054da54638212";
+      };
+      aarch64-darwin = {
+        url     = "https://download.visualstudio.microsoft.com/download/pr/b18cf197-e563-4d4c-8e4b-6d88141f2f76/9bf25fecda59a63c9d52a8f8f531de2f/dotnet-runtime-7.0.0-preview.3.22175.4-osx-arm64.tar.gz";
+        sha512  = "42ed6277a7fc90810cd2b3c233a5664462198e618fe99c5509cc333c12f0d4ed79eda8e9317f9a304abddecb66d653249655e63f3d71237895428b8ec628baea";
+      };
+    };
+  };
+
+  sdk_7_0 = buildNetSdk {
+    version = "7.0.100-preview.3.22179.4";
+    srcs = {
+      x86_64-linux = {
+        url     = "https://download.visualstudio.microsoft.com/download/pr/321f886a-a492-464b-ad17-fecffe104e89/3bbe923e17358e096c5e7aed8a2b2da2/dotnet-sdk-7.0.100-preview.3.22179.4-linux-x64.tar.gz";
+        sha512  = "ec4db3742fd9342d9f876ba3b5b15d71c2ef6e9ce57ea6f5a18c1753118b930797863cb19bb6661b5ab15fab097f8aa47294e60cf74cfbc2953d354c3e6f38cf";
+      };
+      aarch64-linux = {
+        url     = "https://download.visualstudio.microsoft.com/download/pr/ccede891-f921-4292-853e-72dcc5f304c7/30a37128b5cb5ad9b844f83cde0345a6/dotnet-sdk-7.0.100-preview.3.22179.4-linux-arm64.tar.gz";
+        sha512  = "ce8073860b35b4277fcf2efbade1329201716a96919f9246a36d71d9a0f3b2837b5827092546352157a9428b58f69599a6615f318a735ba288e2c8bca0dfdad4";
+      };
+      x86_64-darwin = {
+        url     = "https://download.visualstudio.microsoft.com/download/pr/0397e593-b8aa-4ce1-87e0-c508a44897d2/13a941c3481c26dde1f8d1d2d57a5f7f/dotnet-sdk-7.0.100-preview.3.22179.4-osx-x64.tar.gz";
+        sha512  = "ff780e0da4c5926f273de2f2d13f3342eb3ea98a824147fd003caddd00afa551f78b83a088df460ebf9a476962ac37afe21ea3b88b258d04a2a2ba01a26a19e2";
+      };
+      aarch64-darwin = {
+        url     = "https://download.visualstudio.microsoft.com/download/pr/24274ee9-afd9-4bdf-9729-2c9635d7c2a8/ba5fd3846930536782f44deb41e1bec5/dotnet-sdk-7.0.100-preview.3.22179.4-osx-arm64.tar.gz";
+        sha512  = "3c84fc4450e40a8c787c763a93ba4ea68340ff4196850b7d693afc1f955e45a6dc16adb08d7edc1fb0ad70994bf6c0cd00aa74dcd98ed62f161aa79e67666f91";
+      };
+    };
+  };
 }
