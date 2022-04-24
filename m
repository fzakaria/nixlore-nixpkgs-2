From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Sun, 24 Apr 2022 14:28:49 +0000
Message-ID: <119942.c1107852881@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-1107852881
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this will be useful for separating tests and using the final package for derivations which use a common builder such as openssh and crystal https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/openssh/default.nix

would love to get this in to 22.05

```diff
diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 4245d06a1cd..6527e2689de 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -31,7 +31,7 @@
 }:
 
 with lib;
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: rec {
   inherit pname version src;
 
   patches = [
@@ -95,7 +95,7 @@ stdenv.mkDerivation rec {
 
   hardeningEnable = [ "pie" ];
 
-  doCheck = true;
+  doCheck = false;
   enableParallelChecking = false;
   checkInputs = optional (!stdenv.isDarwin) hostname;
   preCheck = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
@@ -162,6 +162,8 @@ stdenv.mkDerivation rec {
   ];
 
   passthru.tests = {
+    testSuite = finalAttrs.finalPackage.overrideAttrs (_: { doCheck = true; });
+
     borgbackup-integration = nixosTests.borgbackup;
   };
 
@@ -174,4 +176,4 @@ stdenv.mkDerivation rec {
     maintainers = (extraMeta.maintainers or []) ++ (with maintainers; [ eelco aneeshusa ]);
     mainProgram = "ssh";
   } // extraMeta;
-}
+})
```

fwiw i was able to apply this to my system nixpkgs and was able to rebuild my nixos config and home-manager and nothing related to overriding or overlays got rebuilt
