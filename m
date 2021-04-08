From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sway: 1.5 -> 1.6; wlroots: 1.12 -> 1.13
Date: Thu, 08 Apr 2021 14:30:44 +0000
Message-ID: <116544.rc609765108@nixpkgs.nixlore.dev>
In-Reply-To: <116544.patch.e03dde82a74b@nixpkgs.nixlore.dev>
References: <116544@nixpkgs.nixlore.dev> <116544.patch.e03dde82a74b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116544#discussion_r609765108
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

We should re-add `recurseIntoAttrs` for `wayfireApplications-unwrapped` and `wayfirePlugins` (relevant for nix-env, the package search, etc.). That should also fix this nixpkgs-review output:
```
3 packages removed:
wayfire (†0.7.0) wcm (†0.7.0) wf-shell (†0.7.0)
```
