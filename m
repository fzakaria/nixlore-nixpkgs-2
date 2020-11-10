From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add extraConfig
Date: Tue, 10 Nov 2020 17:15:24 +0000
Message-ID: <103323.rc520731972@nixpkgs.nixlore.dev>
In-Reply-To: <103323.patch.6cc7c3823883@nixpkgs.nixlore.dev>
References: <103323@nixpkgs.nixlore.dev> <103323.patch.6cc7c3823883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103323#discussion_r520731972
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -420,6 +428,7 @@ in {
>                'dbtype' => '${c.dbtype}',
>                'trusted_domains' => ${writePhpArrary ([ cfg.hostName ] ++ c.extraTrustedDomains)},
>                'trusted_proxies' => ${writePhpArrary (c.trustedProxies)},
> +              ${optionalString (c.extraConfig != null) c.extraConfig}

It would make sense to leave an `example` in the option, otherwise a developer would have to read the module's code to know how to use this.
