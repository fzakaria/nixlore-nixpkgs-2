From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 07 Jun 2020 20:58:06 +0000
Message-ID: <89572.rc436401192@nixpkgs.nixlore.dev>
In-Reply-To: <89572.patch.52f673320339@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.patch.52f673320339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r436401192
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -6,41 +6,113 @@ let
> [...]
> +    (map (clauseConf "stub-zone") cfg.settings.stub-zone)
> +    (map (clauseConf "forward-zone") cfg.settings.forward-zone)
> +    (clauseConf "python" cfg.settings.python)
> +  ]));
> +
> +  rootTrustAnchorFile = "${cfg.stateDir}/root.key";
> +
> +  unboundWrapped = pkgs.stdenv.mkDerivation {

btw how about `pkgs.runCommand`?
