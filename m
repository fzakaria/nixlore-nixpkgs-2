From: "afix-space" <afix-space@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add cgit sub-service (v2)
Date: Thu, 21 Jan 2021 20:41:33 +0000
Message-ID: <110270.rc562183530@nixpkgs.nixlore.dev>
In-Reply-To: <110270.rc561722842@nixpkgs.nixlore.dev>
References: <110270@nixpkgs.nixlore.dev> <110270.rc561722842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110270#discussion_r562183530
X-GitHub-Login: afix-space
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/cgit.nix b/nixos/modules/services/web-servers/nginx/cgit.nix
> @@ -0,0 +1,130 @@
> [...]
> +
> +        config = mkIf cfg.enable {
> +
> +          locations."${cfg.location}" = {
> +            root = "${pkgs.cgit}/cgit/";
> +            tryFiles = "$uri @cgit";
> +          };
> +          locations."~* ^/(cgit.(css|png)|favicon.ico|robots.txt)" = {

maybe the problem is not that trivial in fact. anyway it's just default options and this shouldn't cause  backward compatibility problem in case of improvement.
