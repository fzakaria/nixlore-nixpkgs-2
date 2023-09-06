From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotify-server: use fetchYarnDeps
Date: Wed, 06 Sep 2023 07:30:43 +0000
Message-ID: <253565.rc1316856825@nixpkgs.nixlore.dev>
In-Reply-To: <253565.rc1316849343@nixpkgs.nixlore.dev>
References: <253565@nixpkgs.nixlore.dev> <253565.rc1316849343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253565#discussion_r1316856825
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

using `${src}` to prepare a fixed-output derivation does not lead to IFD, since the out path of the src derivation is known without building it.

When parsing `"${src}/package.json"`, it would not only have to know the out path where the file will land, but also the contents, hence it would need to build the derivation before continuing with evaluation.
