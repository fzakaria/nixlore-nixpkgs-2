From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prosody: add config check option
Date: Fri, 13 Oct 2023 10:16:50 +0000
Message-ID: <260551.rc1358072084@nixpkgs.nixlore.dev>
In-Reply-To: <260551.rc1356752306@nixpkgs.nixlore.dev>
References: <260551@nixpkgs.nixlore.dev> <260551.rc1356752306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260551#discussion_r1358072084
X-GitHub-Login: SuperSandro2000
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

You don't know any tool by chance where I can pick commits from feature branches into a combined branch? I continued testing this on my combined branch and forgot to move some final fixes over. 🙄
