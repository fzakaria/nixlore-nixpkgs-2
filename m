From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unifi-poller: add service and prometheus-exporter
Date: Sat, 05 Sep 2020 16:54:32 +0000
Message-ID: <96830.rc483967895@nixpkgs.nixlore.dev>
In-Reply-To: <96830.rc483323958@nixpkgs.nixlore.dev>
References: <96830@nixpkgs.nixlore.dev> <96830.rc483323958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96830#discussion_r483967895
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/unifi-poller.nix b/nixos/modules/services/monitoring/unifi-poller.nix
> @@ -0,0 +1,227 @@
> [...]
> +          '';
> +        };
> +        pass = mkOption {
> +          type = types.str;
> +          default = "unifi";
> +          description = ''
> +            Unifi service user password.
> +            If prefixed with "file://" the password will be read from the given file.

@elseym you can have warnings from inside the exporter submodules by using similar hack as the one for deprecated and replaced option names (see the `nginx` and `wireguard` exporter submodules), but so far this was never used.

Adding..
```nix
{
  /* ... */
  imports = [
    ({
      options.warnings = options.warnings;
      config.warnings = [ "some warning" ];
    })
  ];
}
```
..to the submodule should do the trick.

However, I would prefer having the password in a file by default, for example by using a Nix-specific option called `passwordFile` which takes a canonical path that needs to be accessible by the unifi-poller and is internally converted to `pass` and prefixed with `file://` 
This should only cause secrets to be placed in the Nix store, if it is done on purpose by using something like `writeText`.
(Of course this would deviate from the configuration used on other systems, but these don't usually make config files world-readable ^^)

Also, a note about the password file needing to be accessible by the service would probably help with potential issues regarding the deployment of remote hosts in any of the two scenarios.
