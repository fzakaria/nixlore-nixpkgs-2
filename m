From: "lmeunier" <lmeunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ejabberd: not compiled with sqlite support
Date: Sat, 10 Jun 2023 08:10:15 +0000
Message-ID: <161126.c1585555361@nixpkgs.nixlore.dev>
In-Reply-To: <161126@nixpkgs.nixlore.dev>
References: <161126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161126#issuecomment-1585555361
X-GitHub-Login: lmeunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to build ejabberd with sqlite support using the available [ejabberd derivation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/xmpp/ejabberd/default.nix) on nixpkgs. 

Create a new file `/etc/nixos/ejabberd.nix`:
```
{ pkgs, nixpkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    ejabberd
  ];

  nixpkgs.config = {
    packageOverrides = pkgs: {
      ejabberd = pkgs.ejabberd.override { withSqlite = true; };
    };
  };

  services.ejabberd.enable = true;
  services.ejabberd.configFile = /path/to/ejabberd.yml;
  [...]
}
```

The important part is the line `ejabberd = pkgs.ejabberd.override { withSqlite = true; };`.

Then import this file in `/etc/nixos/configuration.nix`:
```
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./ejabberd.nix
    ];
```

And apply changes with this command:
```
nixos-rebuild switch
```

Sources:
* [NixOS doc about package customization](https://nixos.org/manual/nixos/stable/#sec-customising-packages)
*  [ejabberd derivation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/xmpp/ejabberd/default.nix#L7) on nixpkgs to find out that the `withSqlite` argument is set by default to `false`

The only downside is that the new `ejabberd` package with sqlite support must be build as there is no build cache available on https://cache.nixos.org for ejabberd with sqlite support. On my laptop it took a couple of minutes, now I'll test on my rpi3 (and I think it will took a bit more time 🙃 ).

Hope this help.
