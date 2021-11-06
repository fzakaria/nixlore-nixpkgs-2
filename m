From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] makeWrapperAuto: init (declarative wrappers - RFC0075)
Date: Sat, 06 Nov 2021 08:36:48 +0000
Message-ID: <144722.rc744100425@nixpkgs.nixlore.dev>
In-Reply-To: <144722.rc743736990@nixpkgs.nixlore.dev>
References: <144722@nixpkgs.nixlore.dev> <144722.rc743736990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144722#discussion_r744100425
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -676,6 +676,8 @@ with pkgs;
>    makeWrapper = makeSetupHook { deps = [ dieHook ]; substitutions = { shell = targetPackages.runtimeShell; }; }
>                                ../build-support/setup-hooks/make-wrapper.sh;
>  
> +  makeWrapperAuto = callPackage ../build-support/setup-hooks/make-wrapper-auto { };

> Is there a better name for this? `makeWrapperAuto` does not really give away what it does.

Is `wrapAuto` better? The goal is to make it replace `wrapQtAppsHook` and `wrapGAppsHook`. I updated the PR so that `combineWrappersInfo` is a passthru function of the `makeWrapperAuto` hook.
