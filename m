From: "thenbe" <thenbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsa-udev-rules: new rule for voyager keyboard
Date: Sat, 18 Nov 2023 16:02:31 +0000
Message-ID: <258292.rc1398231309@nixpkgs.nixlore.dev>
In-Reply-To: <258292.rc1398211914@nixpkgs.nixlore.dev>
References: <258292@nixpkgs.nixlore.dev> <258292.rc1398211914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258292#discussion_r1398231309
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zsa-udev-rules/default.nix b/pkgs/os-specific/linux/zsa-udev-rules/default.nix
> @@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
>      mkdir -p $out/lib/udev/rules.d
>      cp dist/linux64/50-oryx.rules $out/lib/udev/rules.d/
>      cp dist/linux64/50-wally.rules $out/lib/udev/rules.d/
> +    echo '# Voyager' >> $out/lib/udev/rules.d/50-wally.rules
> +    echo 'SUBSYSTEMS=="usb", ATTRS{idVendor}=="3297", MODE:="0666", SYMLINK+="ignition_dfu"' >> $out/lib/udev/rules.d/50-wally.rules

I think I see what you mean. The other rules do have `TAG+="uaccess"` instead of `MODE...`. I can update this PR if that is the recommended approach. For testing, what I do is update the package definition in my overlays array:

```nix
overlays = [
  (final: prev: {
    zsa-udev-rules = prev.zsa-udev-rules.overrideAttrs (old: {
      installPhase = old.installPhase + ''

        echo '# Keymapp Flashing rules for the Voyager' >> $out/lib/udev/rules.d/50-wally.rules
        echo 'SUBSYSTEMS=="usb", ATTRS{idVendor}=="3297", MODE:="0666", SYMLINK+="ignition_dfu"' >> $out/lib/udev/rules.d/50-wally.rules
      '';
    });
  })
];
```

Note that you need to restart your system for these udev changes to take effect.
