From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow arbitrary parameters in upstream servers
Date: Sat, 06 May 2023 16:45:49 +0000
Message-ID: <224688.rc1186719985@nixpkgs.nixlore.dev>
In-Reply-To: <224688.patch.2809915f19bd@nixpkgs.nixlore.dev>
References: <224688@nixpkgs.nixlore.dev> <224688.patch.2809915f19bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224688#discussion_r1186719985
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -923,13 +923,11 @@ in
> [...]
>                  options = {
> -                  backup = mkOption {
> -                    type = types.bool;
> -                    default = false;
> -                    description = lib.mdDoc ''
> -                      Marks the server as a backup server. It will be passed
> -                      requests when the primary servers are unavailable.
> -                    '';

We should keep `backup` and add a `freeformType = attrOf (oneOf [ bool int str ]);` for the other options. Refer to the [documentation](http://nginx.org/en/docs/http/ngx_http_upstream_module.html#server) for what kinds of parameters the `server` directive accepts.
