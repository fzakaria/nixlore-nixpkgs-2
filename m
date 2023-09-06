From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotify-server: use fetchYarnDeps
Date: Wed, 06 Sep 2023 07:36:39 +0000
Message-ID: <253565.rc1316863131@nixpkgs.nixlore.dev>
In-Reply-To: <253565.rc1316849343@nixpkgs.nixlore.dev>
References: <253565@nixpkgs.nixlore.dev> <253565.rc1316849343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253565#discussion_r1316863131
X-GitHub-Login: doronbehar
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

Hmm I see. I'm asking because it's anoying to also update the `package.json` file along with the two hashes one has to update already when updating such a package... Now I see that the `update.sh` script of this package is not updated to handle the removed `yarn.lock` file... Could you make please the effort to fix that? :pray:
