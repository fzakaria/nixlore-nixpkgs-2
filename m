From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Fri, 09 Sep 2022 09:20:14 +0000
Message-ID: <188002.rc966824274@nixpkgs.nixlore.dev>
In-Reply-To: <188002@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#discussion_r966824274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33509,7 +33509,9 @@ with pkgs;
>    teeworlds = callPackage ../games/teeworlds { };
>  
>    tengine = callPackage ../servers/http/tengine {
> -    modules = with nginxModules; [ rtmp dav moreheaders modsecurity-nginx ];
> +    # We don't use `with` statement here on purpose!
> +    # See https://github.com/NixOS/nixpkgs/pull/10474#discussion_r42369334

Please add a very short summary why.

```suggestion
    # We don't use `with` statement here to not accidentally use packages from `pkgs.`
    # See https://github.com/NixOS/nixpkgs/pull/10474#discussion_r42369334
```
