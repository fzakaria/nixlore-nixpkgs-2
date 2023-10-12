From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prosody: add config check option
Date: Thu, 12 Oct 2023 12:38:22 +0000
Message-ID: <260551.rc1356752306@nixpkgs.nixlore.dev>
In-Reply-To: <260551.patch.e2e3e77ab00f@nixpkgs.nixlore.dev>
References: <260551@nixpkgs.nixlore.dev> <260551.patch.e2e3e77ab00f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260551#discussion_r1356752306
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -755,105 +840,11 @@ in
> [...]
> -          ${ optionalString (v.ssl != null) (createSSLOptsStr v.ssl) }
> -          ${ v.extraConfig }
> -        '') cfg.virtualHosts) }
> +    environment.etc."prosody/prosody.cfg.lua".text = pkgs.runCommandLocal "prosody.cfg.lua" {
> +      nativeBuildInputs = [ cfg.package ];
> +    } ''
> +      ln -s ${configFile} $out
> +      prosodyctl check config $out

This currently runs unconditionally and the `checkConfig` option is unused.
```suggestion
    '' + lib.optionalString cfg.checkConfig ''
      prosodyctl check config $out
```
