From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: extend check redirects
Date: Sun, 02 Jul 2023 10:22:41 +0000
Message-ID: <238846.rc1249413435@nixpkgs.nixlore.dev>
In-Reply-To: <238846.rc1249397126@nixpkgs.nixlore.dev>
References: <238846@nixpkgs.nixlore.dev> <238846.rc1249397126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238846#discussion_r1249413435
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -144,7 +150,12 @@ in
>            checkPhase = lib.optionalString cfg.checkRuleset ''
>              cp $out ruleset.conf
>              ${cfg.preCheckRuleset}
> -            export NIX_REDIRECTS=/etc/protocols=${pkgs.buildPackages.iana-etc}/etc/protocols:/etc/services=${pkgs.buildPackages.iana-etc}/etc/services
> +            export NIX_REDIRECTS=${concatStringsSep ":"
> +              [ "/etc/protocols=${pkgs.buildPackages.iana-etc}/etc/protocols"
> +                "/etc/services=${pkgs.buildPackages.iana-etc}/etc/services"
> +                "/etc/hosts=${config.environment.etc.hosts.source}"

Yeah, it's just hooking the system call wrappers (`open()`, etc.) in libc to rewrite a path.
