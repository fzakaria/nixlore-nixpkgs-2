From: "KyleOndy" <KyleOndy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nzbget: add declarative configuration
Date: Thu, 18 Nov 2021 14:35:27 +0000
Message-ID: <134252.rc752301702@nixpkgs.nixlore.dev>
In-Reply-To: <134252.rc689649299@nixpkgs.nixlore.dev>
References: <134252@nixpkgs.nixlore.dev> <134252.rc689649299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134252#discussion_r752301702
X-GitHub-Login: KyleOndy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
> @@ -64,10 +96,27 @@ in
> [...]
>        ];
> -      preStart = ''
> +      preStart = if cfg.declarativeConfig == null then ''
>          if [ ! -f ${configFile} ]; then
>            ${pkgs.coreutils}/bin/install -m 0700 ${pkg}/share/nzbget/nzbget.conf ${configFile}
>          fi
> +      '' else ''
> +        set -u

💡 That should would work. I'm still getting used to some of the patterns in NixOS. So I should be able to do something like the following:

```nix
services.nzbget = {
  config = {
    # non sensitive things
    Foo = "Bar";
    Bizz = "Baz";
  };
};

# since the above instantiates the systemd service, we're able to configure and override that service.
systemd.services.nzbget.preStart = lib.mkForce ''
  if [ ! -f /var/lib/nzbget/nzbget.conf ]; then
    ${pkgs.coreutils}/bin/install -m 0700 ${config.sops.secrets."nzbget/config".path} /var/lib/nzbget/nzbget.conf
  fi
'';
```
