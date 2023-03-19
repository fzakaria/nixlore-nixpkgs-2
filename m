From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Sun, 19 Mar 2023 19:52:32 +0000
Message-ID: <213510.rc1141458829@nixpkgs.nixlore.dev>
In-Reply-To: <213510.patch.69bb0f94dee2@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev> <213510.patch.69bb0f94dee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#discussion_r1141458829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -499,13 +519,31 @@ in
> [...]
>        defaultListenAddresses = mkOption {
>          type = types.listOf types.str;
>          default = [ "0.0.0.0" ] ++ optional enableIPv6 "[::0]";
>          defaultText = literalExpression ''[ "0.0.0.0" ] ++ lib.optional config.networking.enableIPv6 "[::0]"'';
>          example = literalExpression ''[ "10.0.0.12" "[2002:a00:1::]" ]'';
>          description = lib.mdDoc ''
>            If vhosts do not specify listenAddresses, use these addresses by default.
> +          This is akin to writing `defaultListen = [ { addr = "0.0.0.0" } ... ]`.

```suggestion
          This is akin to writing `defaultListen = [ { addr = "0.0.0.0" } ]`.
```
