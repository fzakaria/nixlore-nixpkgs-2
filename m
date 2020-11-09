From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: Add AppArmor support
Date: Mon, 09 Nov 2020 11:59:22 +0000
Message-ID: <102537.rc519755525@nixpkgs.nixlore.dev>
In-Reply-To: <102537.rc519515886@nixpkgs.nixlore.dev>
References: <102537@nixpkgs.nixlore.dev> <102537.rc519515886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102537#discussion_r519755525
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -51,6 +54,12 @@ in
>          '';
>        };
>  
> +      apparmor = mkOption {
> +        type = types.enum [ true false "required" ];
> +        description = "AppArmor mode for dbus";
> +        default = true;

I added some docs to the option.

I don't think linking to external docs is really helpful since you can either use the [AppArmor GitLab](https://gitlab.com/apparmor/apparmor/-/wikis/AppArmorDBus) which seems to be neither complete nor seems the link to be stable or you can use the [dbus man page](https://dbus.freedesktop.org/doc/dbus-daemon.1.html) that doesn't allow direct linking to that list item since it's not a heading.
