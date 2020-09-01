From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Wordpress improvements
Date: Tue, 01 Sep 2020 18:50:27 +0000
Message-ID: <96910.rc481358226@nixpkgs.nixlore.dev>
In-Reply-To: <96910@nixpkgs.nixlore.dev>
References: <96910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96910#discussion_r481358226
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -647,14 +647,15 @@ in
> [...]
> -      user = cfg.user;
> -      group = mkDefault cfg.group;
> -      email = if hostOpts.adminAddr != null then hostOpts.adminAddr else cfg.adminAddr;
> -      webroot = hostOpts.acmeRoot;
> -      extraDomains = genAttrs hostOpts.serverAliases (alias: null);
> -      postRun = "systemctl reload httpd.service";
> -    }) (filterAttrs (name: hostOpts: hostOpts.enableACME) cfg.virtualHosts);
> +    security.acme.certs = mapAttrs' (name: hostOpts: (

Good catch. The previous code here assumed the attribute name was the host name which is not always the case! Can you file a separate PR for this change? I'd like to get this fix into `master` as soon as possible as we have feature freeze coming up soon.
