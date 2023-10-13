From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prosody: add config check option
Date: Fri, 13 Oct 2023 11:26:27 +0000
Message-ID: <260551.rc1358135155@nixpkgs.nixlore.dev>
In-Reply-To: <260551.patch.e2e3e77ab00f@nixpkgs.nixlore.dev>
References: <260551@nixpkgs.nixlore.dev> <260551.patch.e2e3e77ab00f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260551#discussion_r1358135155
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -755,106 +840,17 @@ in
> [...]
> -          enabled = ${boolToString v.enabled};
> -          ${ optionalString (v.ssl != null) (createSSLOptsStr v.ssl) }
> -          ${ v.extraConfig }
> -        '') cfg.virtualHosts) }
> -    '';
> +    environment.etc."prosody/prosody.cfg.lua".source = if cfg.checkConfig then
> +      pkgs.runCommandLocal "prosody.cfg.lua-checked" {
> +        nativeBuildInputs = [ cfg.package ];

Doesn't this break when build machine and target don't match? I feel like default value of `checkConfig` should reflect this.
