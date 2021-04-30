From: "Glowpelt" <glowpelt@chakat.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl88xxau-aircrack: fc0194 -> c0ce81
Date: Fri, 30 Apr 2021 02:55:16 +0000
Message-ID: <121229.patch.b55e7b78454c@nixpkgs.nixlore.dev>
In-Reply-To: <121229@nixpkgs.nixlore.dev>
References: <121229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121229/commits/b55e7b78454ca4523baa0647c756b0d02282caab
X-GitHub-Login: celestefox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux Kernel 5.8 or about there broke the previous version of this
driver.
---
 pkgs/os-specific/linux/rtl88xxau-aircrack/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl88xxau-aircrack/default.nix b/pkgs/os-specific/linux/rtl88xxau-aircrack/default.nix
index c37c9502d2db..3371a2263dff 100644
--- a/pkgs/os-specific/linux/rtl88xxau-aircrack/default.nix
+++ b/pkgs/os-specific/linux/rtl88xxau-aircrack/default.nix
@@ -2,14 +2,14 @@
 
 stdenv.mkDerivation rec {
   name = "rtl88xxau-aircrack-${kernel.version}-${version}";
-  rev = "fc0194c1d90453bf4943089ca237159ef19a7374";
+  rev = "c0ce81745eb3471a639f0efd4d556975153c666e";
   version = "${builtins.substring 0 6 rev}";
 
   src = fetchFromGitHub {
     owner = "aircrack-ng";
     repo = "rtl8812au";
     inherit rev;
-    sha256 = "0hf7mrvxaskc6qcjar5w81y9xc7s2rlsxp34achyqly2hjg7fgmy";
+    sha256 = "131cwwg3czq0i1xray20j71n836g93ac064nvf8wi13c2wr36ppc";
   };
 
   buildInputs = kernel.moduleBuildDependencies;
