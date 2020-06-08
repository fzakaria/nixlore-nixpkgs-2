From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Mon, 08 Jun 2020 14:23:57 +0000
Message-ID: <89572.rc436748904@nixpkgs.nixlore.dev>
In-Reply-To: <89572.patch.52f673320339@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.patch.52f673320339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r436748904
X-GitHub-Login: aanderse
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

I feel like @Infinisil might have some thoughts on this, possibly regarding `lib.listAsDuplicateKeys`, and how you might only need one option to manage the entire configuration file... :thinking: 

@Infinisil ping ping ping
