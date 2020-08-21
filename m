From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logrotate: switch `paths` option type from listOf to attrsOf
Date: Fri, 21 Aug 2020 01:52:16 +0000
Message-ID: <95809.rc474363817@nixpkgs.nixlore.dev>
In-Reply-To: <95809.patch.00f08005af7d@nixpkgs.nixlore.dev>
References: <95809@nixpkgs.nixlore.dev> <95809.patch.00f08005af7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95809#discussion_r474363817
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -65,41 +106,63 @@ in
> [...]
> +        '';
> +        example = literalExample ''
> +          {
> +            httpd = {
> +              path = "/var/log/httpd/*.log";
> +              user = config.services.httpd.user;
> +              group = config.services.httpd.group;
> +              keep = 7;

Should probably mention and demonstrate the `priority` option in the description and example respectively
