From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: init at 1.2.6-0
Date: Sat, 29 May 2021 01:53:20 +0000
Message-ID: <123426.rc641873623@nixpkgs.nixlore.dev>
In-Reply-To: <123426.rc641868041@nixpkgs.nixlore.dev>
References: <123426@nixpkgs.nixlore.dev> <123426.rc641868041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123426#discussion_r641873623
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/sane_extra_backends/brscan5.nix b/nixos/modules/services/hardware/sane_extra_backends/brscan5.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +in
> +
> +{
> +  options = {
> +
> +    hardware.sane.brscan5.enable =
> +      mkEnableOption "Brother's brscan5 scan backend" // {

`mkEnableOption "thing" // {description = ...` is done in a few other modules (notably, the other sane_extra_backends):
```
nixos/modules/programs/java.nix
nixos/modules/programs/x2goserver.nix
nixos/modules/services/hardware/sane_extra_backends/brscan4.nix
nixos/modules/services/hardware/sane_extra_backends/dsseries.nix
nixos/modules/services/misc/gitea.nix
nixos/modules/services/networking/i2pd.nix
nixos/modules/services/networking/wpa_supplicant.nix
nixos/modules/services/web-apps/wiki-js.nix
nixos/modules/services/x11/xautolock.nix
nixos/modules/virtualisation/virtualbox-host.nix
```

Since this seems unusual I added a commit to simplify this option.

Thanks!
