From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Wed, 17 Feb 2021 17:23:06 +0000
Message-ID: <113244.rc577799783@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc577676221@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc577676221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r577799783
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/meta.nix b/nixos/modules/services/misc/sourcehut/meta.nix
> @@ -0,0 +1,196 @@
> [...]
> +              '')
> +              (builtins.attrNames (filterAttrs
> +                (k: v: !(hasInfix "::" k) && builtins.hasAttr "oauth-client-id" v && v.oauth-client-id != null)
> +                cfg.settings))}
> +          '';
> +
> +          serviceConfig.ExecStart = "${pkgs.sourcehut.metasrht}/bin/metasrht-api -b :5100";
> +          # "${cfg.python}/bin/gunicorn ${drv.pname}.app:app -b ${cfg.address}:${toString port}";

total mistake, thanks! also fixed the hardcoded port according to: https://git.sr.ht/~sircmpwn/meta.sr.ht/tree/master/config.example.ini#L111
