From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: refactor zones from a list to attrset
Date: Mon, 03 May 2021 13:04:59 +0000
Message-ID: <121172.rc625071102@nixpkgs.nixlore.dev>
In-Reply-To: <121172.patch.757a455ddeea@nixpkgs.nixlore.dev>
References: <121172@nixpkgs.nixlore.dev> <121172.patch.757a455ddeea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121172#discussion_r625071102
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -153,18 +161,19 @@ in
>  
>        zones = mkOption {
>          default = [];
> -        type = types.listOf (types.submodule [ { options = bindZoneOptions; } ]);
> +        type = with types; coercedTo (listOf attrs) bindZoneCoerce (attrsOf (types.submodule bindZoneOptions));

Shouldn't backwards compatibility be considered for existing configs? Or is there a reason you can't use `types.oneOf [list attrset]`?
