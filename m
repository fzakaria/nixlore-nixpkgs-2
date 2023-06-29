From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] bpftune: unstable-2023-07-11 -> unstable-2023-07-14, enable parallel building
Date: Thu, 29 Jun 2023 02:11:43 +0000
Message-ID: <240452.patch.bc8224cab6eb@nixpkgs.nixlore.dev>
In-Reply-To: <240452@nixpkgs.nixlore.dev>
References: <240452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240452/commits/bc8224cab6eb57117193f3ac06fcc46d5775cd4c
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/oracle-samples/bpftune/compare/f2eb8e9c020261cc8c58b312841dec32d287a0cc...66620152bf8c37ab592e9273fe87e567126801c2
---
 pkgs/os-specific/linux/bpftune/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/bpftune/default.nix b/pkgs/os-specific/linux/bpftune/default.nix
index 2cdbddc28593..da1bd1b384bb 100644
--- a/pkgs/os-specific/linux/bpftune/default.nix
+++ b/pkgs/os-specific/linux/bpftune/default.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "bpftune";
-  version = "unstable-2023-07-11";
+  version = "unstable-2023-07-14";
 
   src = fetchFromGitHub {
     owner = "oracle-samples";
     repo = "bpftune";
-    rev = "f2eb8e9c020261cc8c58b312841dec32d287a0cc";
-    hash = "sha256-M5Zl4TzifQ3TkmCEBgKtv/kwichUY0PXQaQQThkTn2Q=";
+    rev = "66620152bf8c37ab592e9273fe87e567126801c2";
+    hash = "sha256-U0O+F1DBF1xiaUKklwpZORBwF1T9wHM0SPQKUNaxKZk=";
   };
 
   postPatch = ''
@@ -62,6 +62,8 @@ stdenv.mkDerivation rec {
     inherit (nixosTests) bpftune;
   };
 
+  enableParallelBuilding = true;
+
   meta = with lib; {
     description = "BPF-based auto-tuning of Linux system parameters";
     homepage = "https://github.com/oracle-samples/bpftune";
