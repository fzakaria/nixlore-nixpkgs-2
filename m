From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotify-server: use fetchYarnDeps
Date: Wed, 06 Sep 2023 09:40:58 +0000
Message-ID: <253565.rc1317024760@nixpkgs.nixlore.dev>
In-Reply-To: <253565.rc1316849343@nixpkgs.nixlore.dev>
References: <253565@nixpkgs.nixlore.dev> <253565.rc1316849343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253565#discussion_r1317024760
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gotify/ui.nix b/pkgs/servers/gotify/ui.nix
> @@ -1,12 +1,17 @@
> [...]
>  
>  yarn2nix-moretea.mkYarnPackage rec {
>    pname = "gotify-ui";
>  
>    packageJSON = ./package.json;
> -  yarnNix = ./yarndeps.nix;
> +
> +  offlineCache = fetchYarnDeps {

I will take care of the update script

Long-term, the solution is to deprecate mkYarnPackage, and instead introduce a yarnConfigHook similar to npmConfigHook
