From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] Separate kernel debuginfo into separate output
Date: Tue, 12 Sep 2023 18:29:47 +0000
Message-ID: <254801.patch.a19305b4f9c8@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/a19305b4f9c8840c8b8598ec5e97394f3b21091f
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/sys.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/freebsd/sys.nix b/pkgs/os-specific/bsd/freebsd/sys.nix
index f13f3db295c7..fc42e2f0f1b6 100644
--- a/pkgs/os-specific/bsd/freebsd/sys.nix
+++ b/pkgs/os-specific/bsd/freebsd/sys.nix
@@ -44,7 +44,7 @@ mkDerivation (let
     KMODDIR = "${builtins.placeholder "out"}/kernel";
     DTBDIR = "${builtins.placeholder"out"}/dbt";
 
-    KERN_DEBUGDIR = "${builtins.placeholder "out"}/debug";
+    KERN_DEBUGDIR = "${builtins.placeholder "debug"}/debug";
     KERN_DEBUGDIR_KODIR = "${KERN_DEBUGDIR}/kernel";
     KERN_DEBUGDIR_KMODDIR = "${KERN_DEBUGDIR}/kernel";
 
@@ -72,4 +72,6 @@ mkDerivation (let
     preBuild = ''
       cd ../compile/${cfg}
     '';
+
+    outputs = ["out" "debug"];
   })
