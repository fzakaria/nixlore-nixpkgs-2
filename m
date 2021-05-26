From: "Tobias Bergkvist" <tobias@bergkv.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/49] Add makeBinaryWrapper to pkgs/top-level/all-packages.nix
Date: Wed, 26 May 2021 23:50:22 +0000
Message-ID: <124556.patch.ac99a6ff9889@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556/commits/ac99a6ff9889fa12184aab82642e0e1b4c4d64b0
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 974595bb1192..cbb01ce2c537 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -606,6 +606,8 @@ in
   makeWrapper = makeSetupHook { deps = [ dieHook ]; substitutions = { shell = targetPackages.runtimeShell; }; }
                               ../build-support/setup-hooks/make-wrapper.sh;
 
+  makeBinaryWrapper = makeSetupHook { } ../build-support/setup-hooks/make-binary-wrapper.sh;
+
   makeModulesClosure = { kernel, firmware, rootModules, allowMissing ? false }:
     callPackage ../build-support/kernel/modules-closure.nix {
       inherit kernel firmware rootModules allowMissing;
