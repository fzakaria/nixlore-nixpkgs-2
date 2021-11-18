From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/extra-layouts: avoid all rebuilds
Date: Thu, 18 Nov 2021 02:21:41 +0000
Message-ID: <138207.c972442368@nixpkgs.nixlore.dev>
In-Reply-To: <138207@nixpkgs.nixlore.dev>
References: <138207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138207#issuecomment-972442368
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj @lourkeur A question about this change:

I wrote this patch in the past that I was just going to upstream here, and thenI found this PR:
```patch
commit c53e611b49a8132ff9b187a9c7031f37729f696b
Author: Niklas Hamb?chen <mail@nh2.me>
Date:   Wed Jul 7 23:27:21 2021 +0200

    xserver service: xkbvalidate: Respect `xkbDir`.
    
    Until now, if you set `services.xserver.xkbDir` to a dir containing
    a custom keyboard layout, and making this layout the default via
    `services.xserver.layout`, `xkbvalidate` would complain:
    
        The value `gb-CapsLockIsHyperL' for keyboard layout is invalid.
    
        Please check the definition in `services.xserver.layout'.
    
        Detailed XKB compiler errors:
    
            Couldn't find file "symbols/gb-CapsLockIsHyperL" in include paths
            1 include paths searched:
                /nix/store/x1ahkafwzv66s3yxffvrjc0ixkcjiig6-xkeyboard-config-2.31/etc/X11/xkb
            3 include paths could not be added:
                /homeless-shelter/.config/xkb
                /homeless-shelter/.xkb
                /etc/xkb
            Abandoning symbols file "(unnamed)"
            Failed to compile xkb_symbols
            Failed to compile keymap
    
    This is because the `xkb_*()` functions in `xkbvalidate` were not
    told to use our `xkbDir`.
    
    This commit fixes it by passing the dir as an environment variable
    as described on:
    
    * https://xkbcommon.org/doc/current/group__include-path.html
    * https://xkbcommon.org/doc/current/group__context.html

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 0e141eb11db..8b16c601f77 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -734,11 +734,11 @@ in
       ];
 
     system.extraDependencies = singleton (pkgs.runCommand "xkb-validated" {
-      inherit (cfg) xkbModel layout xkbVariant xkbOptions;
+      inherit (cfg) xkbDir xkbModel layout xkbVariant xkbOptions;
       nativeBuildInputs = with pkgs.buildPackages; [ xkbvalidate ];
       preferLocalBuild = true;
     } ''
-      xkbvalidate "$xkbModel" "$layout" "$xkbVariant" "$xkbOptions"
+      XKB_CONFIG_ROOT="$xkbDir" xkbvalidate "$xkbModel" "$layout" "$xkbVariant" "$xkbOptions"
       touch "$out"
     '');
 
```
So I'm setting `XKB_CONFIG_ROOT` to the `xkbdir` module option, while you're setting:
```nix
"export XKB_CONFIG_ROOT=${config.environment.sessionVariables.XKB_CONFIG_ROOT}"
```
Is one better than the other?

What should we do about there now being 2 correct variables that could be put here (if I understand it correctly)?
