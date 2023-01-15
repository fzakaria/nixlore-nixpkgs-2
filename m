From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.installer.*: increase RAM for the VM
Date: Sun, 15 Jan 2023 14:31:23 +0000
Message-ID: <210919.c1383165826@nixpkgs.nixlore.dev>
In-Reply-To: <210919@nixpkgs.nixlore.dev>
References: <210919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210919#issuecomment-1383165826
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disabling docs in the installer tests is pretty simple:
```diff
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 70f5c9fa009..4bc4a3ae807 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -21,6 +21,8 @@ let
             <nixpkgs/nixos/modules/testing/test-instrumentation.nix>
           ];
 
+        documentation.enable = false;
+
         # To ensure that we can rebuild the grub configuration on the nixos-rebuild
         system.extraDependencies = with pkgs; [ stdenvNoCC ];
 
```
unfortunately we can't tell wether it fully fixes the problem, we haven't seen the swraid test fail yet :( we can tell that it runs a lot quicker though (6 minutes with docs enabled, 4 minutes with docs disabled)

**edit** after running the tests a lot more times it looks like disabling docs does have a significant impact on memory use. got two failures from swraid master now, none with docs disabled (out of 10)
