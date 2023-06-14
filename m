From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Wed, 14 Jun 2023 13:18:13 +0000
Message-ID: <234615.rc1229606989@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1227393178@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1227393178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1229606989
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -229,40 +229,15 @@ in
> [...]
> +        sleep-inactive-battery-type = "nothing";
> +        sleep-inactive-ac-timeout = lib.gvariant.mkInt32 0;
> +        sleep-inactive-battery-timeout = lib.gvariant.mkInt32 0;
>        };
> -    in pkgs.stdenv.mkDerivation {
> -      name = "dconf-gdm-profile";
> -      buildCommand = ''
> -        # Check that the GDM profile starts with what we expect.

I meant adding the profile content into `passthru`:

```nix
passthru = {
  dconfDb = "${finalAttrs.finalPackage}/share/gdm/greeter-dconf-defaults";
  dconfProfile = ''
    user-db:user
    file-db:${finalAttrs.passthru.dconfDb}
  '';
};
```

checking it in `passthru.tests`, and using `gdm.dconfDb`  in the NixOS module.

It will require switching the package to `finalAttrs` first (see e.g. https://github.com/NixOS/nixpkgs/pull/237140).
