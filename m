From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Mon, 08 Jun 2020 13:25:03 +0000
Message-ID: <89572.rc436697884@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc436401192@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc436401192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r436697884
X-GitHub-Login: aanderse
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

@rissson from what @Ma27 said it seems like there might be no hard requirement to store secrets in this file. Is that your understanding as well? If there is no requirement to store secrets in this file then we should not keep a copy of this file in the mutable state directory.
