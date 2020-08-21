From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logrotate: switch `paths` option type from listOf to attrsOf
Date: Fri, 21 Aug 2020 02:31:57 +0000
Message-ID: <95809.rc474374061@nixpkgs.nixlore.dev>
In-Reply-To: <95809.rc474363817@nixpkgs.nixlore.dev>
References: <95809@nixpkgs.nixlore.dev> <95809.rc474363817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95809#discussion_r474374061
X-GitHub-Login: aanderse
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

Good point. Will do.
