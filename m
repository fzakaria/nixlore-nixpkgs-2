From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Sat, 13 Feb 2021 19:19:10 +0000
Message-ID: <110615.rc575703059@nixpkgs.nixlore.dev>
In-Reply-To: <110615.rc563183657@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev> <110615.rc563183657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#discussion_r575703059
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -17,6 +17,26 @@ let
> [...]
> +  # Helpers for generating the pipewire JSON config file
> +  mkSPAValueString = v:
> +    if      builtins.isList       v then "[${lib.concatMapStringsSep " " mkSPAValueString v}]"
> +    else if lib.types.attrs.check v then
> +      "{${lib.concatStringsSep " " (mkSPAKeyValue { _SPA_DUP = v._type or "" == "_SPA_DUP"; } v)}}"
> +    else lib.generators.mkValueStringDefault {} v;
> +
> +  mkSPAKeyValue = { _SPA_DUP ? false }: attrs: map (def: def.content) (lib.sortProperties

If we're making converting the JSON to Nix sets before reconverting that to SPA JSON then more or less you'll still need parts of this. `sortProperties` will definitely be needed because of the `load-module` ordering dependency.
