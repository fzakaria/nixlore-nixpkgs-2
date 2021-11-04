From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Thu, 04 Nov 2021 15:52:49 +0000
Message-ID: <135966.rc742973821@nixpkgs.nixlore.dev>
In-Reply-To: <135966.patch.78cdbf1ec89a@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.patch.78cdbf1ec89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r742973821
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32720,6 +32722,14 @@ with pkgs;
>  
>    wordpress = callPackage ../servers/web-apps/wordpress { };
>  
> +  wordpressPackages = callPackage ../servers/web-apps/wordpress/themes-and-plugins {
> +    plugins = builtins.fromJSON (builtins.readFile ../servers/web-apps/wordpress/themes-and-plugins/plugins.json);

```suggestion
    plugins = lib.importJSON ../servers/web-apps/wordpress/themes-and-plugins/plugins.json;
```
...
