From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Wed, 02 Sep 2020 16:07:21 +0000
Message-ID: <89572.rc482189902@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc436748904@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc436748904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r482189902
X-GitHub-Login: rissson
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

Oh yes indeed, it seems I wasn't reading the up-to-date manpage. Will change this right away
