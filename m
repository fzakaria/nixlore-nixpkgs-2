From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mandoc: init; nixos/documentation: refactor
Date: Mon, 08 Nov 2021 17:54:46 +0000
Message-ID: <139333.rc744963790@nixpkgs.nixlore.dev>
In-Reply-To: <139333.rc743938865@nixpkgs.nixlore.dev>
References: <139333@nixpkgs.nixlore.dev> <139333.rc743938865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139333#discussion_r744963790
X-GitHub-Login: sternenseemann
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

Done, thanks!
