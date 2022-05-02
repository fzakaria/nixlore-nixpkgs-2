From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] buildLinux: extraPassthru is passed through
Date: Mon, 02 May 2022 19:56:40 +0000
Message-ID: <171308.patch.6e3378e51f31@nixpkgs.nixlore.dev>
In-Reply-To: <171308@nixpkgs.nixlore.dev>
References: <171308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171308/commits/6e3378e51f3184536af9b604f7d81460596c0ba9
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 5a39ef915000..3f6245a62abb 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -50,6 +50,7 @@
 , ignoreConfigErrors ? stdenv.hostPlatform.linux-kernel.name != "pc" ||
                        stdenv.hostPlatform != stdenv.buildPlatform
 , extraMeta ? {}
+, extraPassthru ? {}
 
 , isZen      ? false
 , isLibre    ? false
@@ -225,7 +226,7 @@ let
           ) overridableKernel;
       };
     in [ (nixosTests.kernel-generic.testsForKernel overridableKernel) ] ++ kernelTests;
-  };
+  } // extraPassthru;
 
   finalKernel = lib.extendDerivation true passthru kernel;
 in finalKernel
