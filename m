From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] tree-wide: fix unused installCheckPhase's (or be explicit about disabling them)
Date: Fri, 01 Apr 2022 14:13:35 +0000
Message-ID: <166730.c1085956529@nixpkgs.nixlore.dev>
In-Reply-To: <166730@nixpkgs.nixlore.dev>
References: <166730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166730#issuecomment-1085956529
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it'd be nice if stdenv would check it for us

i tried the following but it didn't work
```diff
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 2465449867c..2037cd65bb6 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -66,7 +66,7 @@ in
 
 # TODO(@Ericson2314): Make unconditional / resolve #33599
 # InstallCheck phase
-, doInstallCheck ? config.doCheckByDefault or false
+, doInstallCheck ? config.doCheckByDefault or null
 
 , # TODO(@Ericson2314): Make always true and remove
   strictDeps ? stdenv.hostPlatform != stdenv.buildPlatform
@@ -97,6 +97,8 @@ in
 
 , ... } @ attrs:
 
+assert lib.assertMsg (attrs ? installCheckPhase && doInstallCheck == null) "doInstallCheck must be set when InstallCheckPhase is set";
+
 let
   # TODO(@oxij, @Ericson2314): This is here to keep the old semantics, remove when
   # no package has `doCheck = true`.
```

cc @Ericson2314
