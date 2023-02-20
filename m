From: "0xSbock" <0xSbock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zammad: 5.1.1 -> 5.3.1
Date: Mon, 20 Feb 2023 16:50:59 +0000
Message-ID: <217329.rc1112177105@nixpkgs.nixlore.dev>
In-Reply-To: <217329.rc1112137353@nixpkgs.nixlore.dev>
References: <217329@nixpkgs.nixlore.dev> <217329.rc1112137353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217329#discussion_r1112177105
X-GitHub-Login: 0xSbock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/misc/zammad/default.nix b/pkgs/applications/networking/misc/zammad/default.nix
> @@ -94,6 +94,8 @@ let
>      yarnLock = ./yarn.lock;
>      yarnNix = ./yarn.nix;
>      packageJSON = ./package.json;
> +    #FIXME: packageResolutions should be remove when https://github.com/NixOS/nixpkgs/pull/214952/ is merged
> +    packageResolutions = (lib.importJSON ./package.json).resolutions;

without the `packageResolutions` key this wouldn't build. i wanted to make it easier in the future to remove this line again if it isn't needed anymore. should i refer to the open issue in some other way?
