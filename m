From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Sun, 19 Mar 2023 19:21:20 +0000
Message-ID: <213510.rc1141454735@nixpkgs.nixlore.dev>
In-Reply-To: <213510.patch.69bb0f94dee2@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev> <213510.patch.69bb0f94dee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#discussion_r1141454735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -290,24 +290,43 @@ let
> [...]
> +
>          defaultListen =
>            if vhost.listen != [] then vhost.listen
> +          else
> +          if cfg.defaultListen != [] then defaultListen1
> +            # Cleanup nulls which will mess up with //.
> +            # TODO: is there a better way to achieve this? i.e. mergeButIgnoreNullPlease?
> +            (map (listenLine: filterAttrs (_: v: !(isNull v)) listenLine) cfg.defaultListen)

```suggestion
            (map (listenLine: filterAttrs (_: v: (v != null)) listenLine) cfg.defaultListen)
```
