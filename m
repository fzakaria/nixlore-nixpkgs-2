From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mandoc: init; nixos/documentation: refactor
Date: Fri, 05 Nov 2021 19:53:04 +0000
Message-ID: <139333.rc743938865@nixpkgs.nixlore.dev>
In-Reply-To: <139333.patch.5f3913799cf5@nixpkgs.nixlore.dev>
References: <139333@nixpkgs.nixlore.dev> <139333.patch.5f3913799cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139333#discussion_r743938865
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -0,0 +1,61 @@
> [...]
> +      etc."man.conf".text = lib.concatMapStrings (path: ''
> +        manpath /run/current-system/sw/${path}
> +      '') cfg.manPath;
> +
> +      # create mandoc.db for whatis(1), apropos(1) and man(1) -k
> +      # TODO(@sternenseemman): fix symlinked directories not getting indexed,
> +      # see: https://inbox.vuxu.org/mandoc-tech/20210906171231.GF83680@athene.usta.de/T/#e85f773c1781e3fef85562b2794f9cad7b2909a3c
> +      extraSetup = lib.optionalString config.documentation.man.generateCaches ''

`lib.mkIf` should be used if possible.
