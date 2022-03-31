From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/22] python3Packages.fenics: doInstallCheck = false (NFC)
Date: Thu, 31 Mar 2022 23:20:41 +0000
Message-ID: <166730.patch.1a9094fd520c@nixpkgs.nixlore.dev>
In-Reply-To: <166730@nixpkgs.nixlore.dev>
References: <166730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166730/commits/1a9094fd520cb14cd8f92659f11731da489153f8
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same behavior but be explicit.
Add comment with error encountered during install check.

Note that the installCheckPhase isn't reached currently,
because the build itself fails.
This will be fixed in a separate PR (split out from this stack).
---
 pkgs/development/libraries/science/math/fenics/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/science/math/fenics/default.nix b/pkgs/development/libraries/science/math/fenics/default.nix
index 2690d544c2c8..67bc9dbdbfe2 100644
--- a/pkgs/development/libraries/science/math/fenics/default.nix
+++ b/pkgs/development/libraries/science/math/fenics/default.nix
@@ -218,6 +218,7 @@ let
       "-DDOLFIN_ENABLE_SLEPC=OFF"
       "-DDOLFIN_ENABLE_TRILINOS=OFF"
     ];
+    doInstallCheck = false; # make: *** No rule to make target 'runtests'.  Stop.
     installCheckPhase = ''
       source $out/share/dolfin/dolfin.conf
       make runtests
