From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/autostart: add xdg.autostart.packages
Date: Wed, 25 Sep 2024 15:22:07 +0000
Message-ID: <252508.rc1775444386@nixpkgs.nixlore.dev>
In-Reply-To: <252508.rc1555919277@nixpkgs.nixlore.dev>
References: <252508@nixpkgs.nixlore.dev> <252508.rc1555919277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252508#discussion_r1775444386
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/autostart.nix b/nixos/modules/config/xdg/autostart.nix
> @@ -1,26 +1,40 @@
> [...]
>        default = true;
>        description = lib.mdDoc ''
>          Whether to install files to support the
>          [XDG Autostart specification](https://specifications.freedesktop.org/autostart-spec/autostart-spec-latest.html).
>        '';
>      };
> +    xdg.autostart.packages = lib.mkOption {
> +      type = with lib.types; listOf package;

Thinking about it some more, I would say creating new autostart files should be out of scope of the autostart module.

To reduce maintenance burden, I would like to narrow down various freedesktop modules to only handle the core functionality, which here is just making sure autostart files are available where XDG-compliant launchers expect them.

I think the ideal API for this would be something like:

```nix
environment.systemPackages = [
  (pkgs.mkAutostartFileFromLauncher pkgs.firefox "firefox")
];
```
