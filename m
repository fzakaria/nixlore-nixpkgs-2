From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sway: 1.5 -> 1.6; wlroots: 1.12 -> 1.13
Date: Thu, 08 Apr 2021 15:13:08 +0000
Message-ID: <116544.rc609809185@nixpkgs.nixlore.dev>
In-Reply-To: <116544.rc609765108@nixpkgs.nixlore.dev>
References: <116544@nixpkgs.nixlore.dev> <116544.rc609765108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116544#discussion_r609809185
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26432,10 +26440,12 @@ in
> [...]
>    wayfireApplications = wayfireApplications-unwrapped.withPlugins (plugins: [ plugins.wf-shell ]);
>    inherit (wayfireApplications) wayfire wcm;
> -  wayfireApplications-unwrapped = recurseIntoAttrs (callPackage ../applications/window-managers/wayfire/applications.nix { });
> -  wayfirePlugins = recurseIntoAttrs (callPackage ../applications/window-managers/wayfire/plugins.nix {
> +  wayfireApplications-unwrapped =
> +    (callPackage ../applications/window-managers/wayfire/applications.nix { }).
> +    extend (_: _: { wlroots = wlroots_0_12; });
> +  wayfirePlugins = callPackage ../applications/window-managers/wayfire/plugins.nix {

It used to be on both `wayfireApplications-unwrapped` and `wayfirePlugins` (s. diff) which is why I'd keep it on both.
