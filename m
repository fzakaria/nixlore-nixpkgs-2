From: "shadeyg56" <shadeyg56@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] auto-cpufreq: revert unnecessary move of code
Date: Mon, 02 Oct 2023 23:13:16 +0000
Message-ID: <258684.patch.95a3b0df98bf@nixpkgs.nixlore.dev>
In-Reply-To: <258684@nixpkgs.nixlore.dev>
References: <258684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258684/commits/95a3b0df98bf10b5591c3e316220dc1cf6513bbf
X-GitHub-Login: shadeyg56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/auto-cpufreq/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/system/auto-cpufreq/default.nix b/pkgs/tools/system/auto-cpufreq/default.nix
index 9a74a58be205..e24777dda894 100644
--- a/pkgs/tools/system/auto-cpufreq/default.nix
+++ b/pkgs/tools/system/auto-cpufreq/default.nix
@@ -50,11 +50,10 @@ python3Packages.buildPythonPackage rec {
       inherit version;
     })
 
-     # patch to prevent update
-    ./prevent-update.patch
-
     # patch to prevent script copying and to disable install
     ./prevent-install-and-copy.patch
+     # patch to prevent update
+    ./prevent-update.patch
  ];
 
   postPatch = ''
