From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prosody: add config check option
Date: Tue, 05 Dec 2023 21:26:04 +0000
Message-ID: <260551.rc1416296118@nixpkgs.nixlore.dev>
In-Reply-To: <260551.rc1358135155@nixpkgs.nixlore.dev>
References: <260551@nixpkgs.nixlore.dev> <260551.rc1358135155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260551#discussion_r1416296118
X-GitHub-Login: SuperSandro2000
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

It shouldn't break as we are using nativeBuildInputs.
If it turns out to be a problem we can always try fixing it later.
