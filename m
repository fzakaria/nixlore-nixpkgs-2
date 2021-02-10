From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: fix lua paths
Date: Wed, 10 Feb 2021 19:46:55 +0000
Message-ID: <108511.rc574025491@nixpkgs.nixlore.dev>
In-Reply-To: <108511.patch.7c121e60c562@nixpkgs.nixlore.dev>
References: <108511@nixpkgs.nixlore.dev> <108511.patch.7c121e60c562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108511#discussion_r574025491
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -333,7 +340,7 @@ let
>  
>      ${sslConf}
>  
> -    ${if cfg.package.luaSupport then luaSetPaths else ""}
> +    ${optionalString (cfg.package.luaSupport or false) luaSetPaths}

```suggestion
    ${optionalString cfg.package.luaSupport luaSetPaths}
```
