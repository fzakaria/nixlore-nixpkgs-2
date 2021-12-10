From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papermc: 1.17.1r97 -> 1.17.1r399
Date: Fri, 10 Dec 2021 05:20:09 +0000
Message-ID: <149989.rc766345044@nixpkgs.nixlore.dev>
In-Reply-To: <149989.patch.53d7554d151c@nixpkgs.nixlore.dev>
References: <149989@nixpkgs.nixlore.dev> <149989.patch.53d7554d151c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149989#discussion_r766345044
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/papermc/default.nix b/pkgs/games/papermc/default.nix
> @@ -1,10 +1,10 @@
>  { lib, stdenv, fetchurl, bash, jre }:
>  let
>    mcVersion = "1.17.1";
> -  buildNum = "97";
> +  buildNum = "399";
>    jar = fetchurl {
>      url = "https://papermc.io/api/v1/paper/${mcVersion}/${buildNum}/download";

```
❯ ./results/papermc/bin/minecraft-server
Exception in thread "main" io.papermc.fourohfour.FourOhFour:

############################################################################################
#                                                                                          #
#                                        Hey there!                                        #
#                                                                                          #
#------------------------------------------------------------------------------------------#
#                                                                                          #
#   The endpoint you downloaded this application from is no longer in service. In order    #
#     to continue using this application, please view our API documentation for details    #
#     on how to access downloads: https://papermc.io/api/docs/                             #
#                                                                                          #
############################################################################################
```
```suggestion
    url = "https://papermc.io/api/v2/projects/paper/versions/${mcVersion}/builds/${buildNum}/downloads/paper-${mcVersion}-${buildNum}.jar";
```
