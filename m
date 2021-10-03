From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gkraken: init at 1.1.6, nixos/gkraken: init
Date: Sun, 03 Oct 2021 13:42:43 +0000
Message-ID: <140309.rc720831243@nixpkgs.nixlore.dev>
In-Reply-To: <140309.rc720744621@nixpkgs.nixlore.dev>
References: <140309@nixpkgs.nixlore.dev> <140309.rc720744621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140309#discussion_r720831243
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/gkraken.nix b/nixos/modules/hardware/gkraken.nix
> @@ -0,0 +1,18 @@
> [...]
> +{
> +  options.hardware.gkraken = {
> +    enable = mkEnableOption "gkraken's udev rules for NZXT AIO liquid coolers";
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.udev.packages = with pkgs; [
> +      gkraken

I added `outputs = [ "out" "udev" ];` and replaced the `$out`s in the postInstall script to `$udev`. The file was written to the `udev` output properly. When I went and tried to include `gkraken.udev` in my system's `services.udev.packages` however it would fail to find the udev rule.

```
Generating hwdb database...
Adding rules for package /nix/store/03vdwkhxalw48r9xi4x73092b4mmicdl-gkraken-1.1.6
Adding rules for package /nix/store/rzh2yms7jnjh84gydk7ncilp1bcfkjnn-elementary-settings-daemon-3.34.1
Copying /nix/store/rzh2yms7jnjh84gydk7ncilp1bcfkjnn-elementary-settings-daemon-3.34.1/lib/udev/rules.d/61-gnome-settings-daemon-rfkill.rules to /nix/store/jl4l1q00bivng4yrnmv8cazjg33x183b-udev-rules/61-gnome-settings-daemon-rfkill.rules
```

And trying to launch graken would give me an error about missing permissions to my AIO. Changing everything back to `$out` and `gkraken` made it work again.

```
Generating hwdb database...
building '/nix/store/fxibdkahcns656i5ys5jak4yvkkc8549-udev-rules.drv'...
Adding rules for package /nix/store/wkblvw1jiicxv8ilz5c3vxzwspm4dps9-gkraken-1.1.6
Copying /nix/store/wkblvw1jiicxv8ilz5c3vxzwspm4dps9-gkraken-1.1.6/lib/udev/rules.d/60-gkraken.rules to /nix/store/x3gmajd6hbgpvignqrpvhipacpk5f38p-udev-rules/60-gkraken.rules
Adding rules for package /nix/store/rzh2yms7jnjh84gydk7ncilp1bcfkjnn-elementary-settings-daemon-3.34.1
Copying /nix/store/rzh2yms7jnjh84gydk7ncilp1bcfkjnn-elementary-settings-daemon-3.34.1/lib/udev/rules.d/61-gnome-settings-daemon-rfkill.rules to /nix/store/x3gmajd6hbgpvignqrpvhipacpk5f38p-udev-rules/61-gnome-settings-daemon-rfkill.rules
```
