From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Mon, 03 May 2021 17:25:52 +0000
Message-ID: <104457.rc625241609@nixpkgs.nixlore.dev>
In-Reply-To: <104457.patch.c646d375d3a2@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.patch.c646d375d3a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r625241609
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -0,0 +1,557 @@
> [...]
> +            };
> +          };
> +        };
> +        options.coderepo = mkOption {
> +          default = {};
> +          description = "code repositories";
> +          type = types.attrsOf (types.submodule {
> +            freeformType = types.either (types.attrsOf iniAtom) iniAtom;

Although this won't work here. However, you can get access to the ini atom type with `gitIni.type.functor.wrapped.functor.wrapped`

I'm a bit confused here though, how can this be `attrsOf iniAtom`? Wouldn't that be three nestings then? There is the `coderepo` attribute, then we have an `attrsOf`, and then another `attrsOf`. And INI only supports 2-level nestings.
