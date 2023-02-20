From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zammad: 5.1.1 -> 5.3.1
Date: Mon, 20 Feb 2023 16:12:29 +0000
Message-ID: <217329.rc1112137353@nixpkgs.nixlore.dev>
In-Reply-To: <217329.patch.145984afa4a4@nixpkgs.nixlore.dev>
References: <217329@nixpkgs.nixlore.dev> <217329.patch.145984afa4a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217329#discussion_r1112137353
X-GitHub-Login: SuperSandro2000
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

That PR cannot be merged unless it gets fundamentally reworked because it uses IFD.
