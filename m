From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Thu, 29 Oct 2020 22:51:42 +0000
Message-ID: <97372.rc514612172@nixpkgs.nixlore.dev>
In-Reply-To: <97372.rc514139926@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev> <97372.rc514139926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#discussion_r514612172
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/promscale.nix b/nixos/tests/promscale.nix
> @@ -0,0 +1,146 @@
> [...]
> +            services.promscale.extraOptions = [
> +              "-db-writer-connection-concurrency 1"
> +            # "-web-cors-origin .*" # corsOrigin:0xc0002da140
> +            # "-web-cors-origin example.com.*" # corsOrigin:0xc00016df40
> +            # "-web-cors-origin example.com/public/.*" # corsOrigin:0xc00016dea0
> +            ];
> +            services.postgresql = {
> +              authentication = pkgs.lib.mkOverride 10 ''

Doesn't seem to work without `authentication` set and `db-host = "/run/postgresql/";`.
Seems with these settings promscale is started before postgres is up.
