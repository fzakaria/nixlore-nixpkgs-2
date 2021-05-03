From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: refactor zones from a list to attrset
Date: Mon, 03 May 2021 13:21:22 +0000
Message-ID: <121172.rc625080649@nixpkgs.nixlore.dev>
In-Reply-To: <121172.rc625071102@nixpkgs.nixlore.dev>
References: <121172@nixpkgs.nixlore.dev> <121172.rc625071102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121172#discussion_r625080649
X-GitHub-Login: eyJhb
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

As far as I understood and tested, this is where `coercedTo` comes into play.
Both the old syntax and the new syntax should work fine, and is also what I got from testing it :)
