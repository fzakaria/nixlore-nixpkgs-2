From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Fixes for account creation and remove tmpfiles usage
Date: Sat, 09 Jan 2021 14:33:12 +0000
Message-ID: <106857.rc554433691@nixpkgs.nixlore.dev>
In-Reply-To: <106857.rc551016676@nixpkgs.nixlore.dev>
References: <106857@nixpkgs.nixlore.dev> <106857.rc551016676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106857#discussion_r554433691
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -664,21 +695,25 @@ in {
> [...]
> +        accountTargets = mapAttrs' (hash: confs: let
> +          leader = "acme-${(builtins.head confs).cert}.service";
> +          dependantServices = map (conf: "acme-${conf.cert}.service") (builtins.tail confs);
> +        in nameValuePair "acme-account-${hash}" {
> +          requiredBy = dependantServices;
> +          before = dependantServices;
> +          requires = [ leader ];
> +          after = [ leader ];

Yeah, they will fail, and I think that's fine. It could fail for reasons relating to creating an account, and you wouldn't want all your other cert services to then hammer LetsEncrypt and get the same errors (and subsequently get rate limited). I can understand a situation where the leader fails for non-account related reasons (domain ownership, web server config, etc) but again it should be intervened by the user at that point.
