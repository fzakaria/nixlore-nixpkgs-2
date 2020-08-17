From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Mon, 17 Aug 2020 22:37:54 +0000
Message-ID: <89572.rc471812525@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc436748904@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc436748904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r471812525
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -6,41 +6,124 @@ let
> [...]
> +          filterAttrs (_: v: v != null) conf
> +        )
> +      )));
> +
> +  confFile = pkgs.writeText "unbound.conf" (concatStringsSep "\n" (flatten [
> +    (clauseConf "server" cfg.settings.server)
> +    (clauseConf "remote-control" cfg.settings.remote-control)
> +    (map (clauseConf "stub-zone") cfg.settings.stub-zone)

Yeah this here isn't very `settings`-like, as it doesn't support arbitrary clauses (of which apparently there are many according to `man unbound.conf`).
