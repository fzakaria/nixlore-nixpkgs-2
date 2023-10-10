From: "dongcarl" <dongcarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Allow empty port for listen directive (for unix socket)
Date: Tue, 10 Oct 2023 00:23:32 +0000
Message-ID: <257262.rc1351063084@nixpkgs.nixlore.dev>
In-Reply-To: <257262.rc1349690649@nixpkgs.nixlore.dev>
References: <257262@nixpkgs.nixlore.dev> <257262.rc1349690649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257262#discussion_r1351063084
X-GitHub-Login: dongcarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -31,12 +31,12 @@ with lib;
> [...]
> +            description = lib.mdDoc "Listen address.";
>            };
>            port = mkOption {
> -            type = port;
> +            type = types.nullOr port;
>              description = lib.mdDoc "Port number.";
> -            default = 80;
> +            default = null;

I might be mistaken, but if the default is `80`, then wouldn't unix socket users need to explicitly specify this?
```
{
  addr = "unix:/var/run/nginx.sock";
  port = null;
}
```

I'm happy to add on to the description if people feel strongly about it, but not sure that we should in case `nginx`'s behavior for the default changes in the future.
