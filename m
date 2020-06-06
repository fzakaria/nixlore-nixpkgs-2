From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sat, 06 Jun 2020 01:29:12 +0000
Message-ID: <89572.rc436225008@nixpkgs.nixlore.dev>
In-Reply-To: <89572.patch.52f673320339@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.patch.52f673320339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r436225008
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -6,41 +6,113 @@ let
> [...]
> -      ${interfaces}
> -      ${access}
> -      ${trustAnchor}
> -    ${cfg.extraConfig}
> -    ${forward}
> -  '';
> +  settingsSubmodule = let
> +    validConfigTypes = with types; either int (either str (either bool float));

You can write this as `oneOf [ bool float int str ];`.

If I were a functional programmer I feel like I'd suggest something that evaluates lazy like...
```
let
  validConfigTypes = with types; oneOf [ bool float int str (listOf validConfigTypes) ];
in
```
but I'm not a functional programmer, so I'll let someone else suggest something like that.
