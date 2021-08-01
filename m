From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mjpg-streamer: Extend options for multiple inputs
Date: Sun, 01 Aug 2021 08:16:24 +0000
Message-ID: <132224.rc680472511@nixpkgs.nixlore.dev>
In-Reply-To: <132224.patch.a145ecdb552a@nixpkgs.nixlore.dev>
References: <132224@nixpkgs.nixlore.dev> <132224.patch.a145ecdb552a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132224#discussion_r680472511
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mjpg-streamer.nix b/nixos/modules/services/networking/mjpg-streamer.nix
> @@ -67,12 +69,14 @@ in {
> [...]
> -      script = ''
> -        IPLUGIN="${cfg.inputPlugin}"
> -        OPLUGIN="${cfg.outputPlugin}"
> -        OPLUGIN="''${OPLUGIN//@www@/${pkgs.mjpg-streamer}/share/mjpg-streamer/www}"
> -        exec ${pkgs.mjpg-streamer}/bin/mjpg_streamer -i "$IPLUGIN" -o "$OPLUGIN"
> -      '';
> +      script = let
> +        inputPlugins = foldr (input: acc: "-i \"" + input + "\" " + acc) "" cfg.inputPlugins;

```suggestion
        inputPlugins = foldr (input: acc: ''-i "${input}" ${acc}'') "" cfg.inputPlugins;
```
