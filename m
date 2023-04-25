From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add tls option
Date: Tue, 25 Apr 2023 11:33:10 +0000
Message-ID: <227401.rc1176383322@nixpkgs.nixlore.dev>
In-Reply-To: <227401.rc1176342775@nixpkgs.nixlore.dev>
References: <227401@nixpkgs.nixlore.dev> <227401.rc1176342775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227401#discussion_r1176383322
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -318,6 +362,15 @@ in {
>          $(primary_domain) = ${cfg.primaryDomain}
>          $(local_domains) = ${toString cfg.localDomains}
>          hostname ${cfg.hostname}
> +
> +        ${if (cfg.tls.loader == "file") then ''
> +          tls file ${toString (
> +            zipListsWith (a: b: a + " " +  b) cfg.tls.certPaths cfg.tls.keyPaths

Since I wont going to use this feature I thought about skipping it for this PR. Do you think it should be integrated?
