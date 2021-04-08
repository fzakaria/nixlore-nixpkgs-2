From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sway: 1.5 -> 1.6; wlroots: 1.12 -> 1.13
Date: Thu, 08 Apr 2021 14:35:31 +0000
Message-ID: <116544.rc609769959@nixpkgs.nixlore.dev>
In-Reply-To: <116544.rc609765108@nixpkgs.nixlore.dev>
References: <116544@nixpkgs.nixlore.dev> <116544.rc609765108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116544#discussion_r609769959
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

If you don't mind you could also drop `being cage and wayfire.` from this commit message (there are more affected packages now but we don't need to name them in the commit message).

(The Wayfire change could be an extra commit as we're also making it extensible but that's likely not worth the effort so feel free to ignore that, depending on what you prefer.)
