From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: add declarative profiles
Date: Mon, 09 Oct 2023 14:12:58 +0000
Message-ID: <254647.rc1350365348@nixpkgs.nixlore.dev>
In-Reply-To: <254647.rc1323596920@nixpkgs.nixlore.dev>
References: <254647@nixpkgs.nixlore.dev> <254647.rc1323596920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254647#discussion_r1350365348
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -379,6 +380,52 @@ in {
>            for more details.
>          '';
>        };
> +      ensure-profiles = {
> +        profiles = mkOption {
> +          type = types.attrsOf ini.type;

I now added the bare-minimum of checks. I would have liked to add more for example something like:
```nix
    networking.networkmanager.ensure-profiles.profiles = with lib.types; mkOption {
      type = attrsOf (submodule {
        freeformType = ini.type;

        options = {
          connection = {
            id = lib.mkOption {
              default = null;
              type = str;
            };
            type = lib.mkOption {
              default = null;
              type = str;
            };
          };

          wifi = {
            mode = lib.mkOption {
              default = null;
              type = str;
            };
            ssid = lib.mkOption {
              default = null;
              type = str;
            };
          };
        };
      });
```
which works for every wifi connection but not for any other connection type and doing it with a sub modules that defaults to a empty attrset causes the ini contain empty sections which in turn cause the NM parser to fail when parsing the profile files and setting it to null also doesn't work because then the ini atom type check fails. The way to solve this would be to make wifi optional at this level:
```nix
          wifi = here {
```
but I don't know of a way to do that and already spent a lot of time on looking at this so I would call it good enough if no one else has a idea on how to solve that in a simple-ish way.
