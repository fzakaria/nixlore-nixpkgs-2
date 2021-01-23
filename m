From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Sat, 23 Jan 2021 18:27:42 +0000
Message-ID: <110615.rc563183657@nixpkgs.nixlore.dev>
In-Reply-To: <110615.patch.0fd29f6ce02e@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev> <110615.patch.0fd29f6ce02e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#discussion_r563183657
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

I couldn't get this working in any sort of elegant fashion, though the only part affected by this is the `objects` field for `pipewire.conf`.
