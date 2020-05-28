From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 20.0.2 -> 20.0.7
Date: Thu, 28 May 2020 12:05:32 +0000
Message-ID: <89105.rc431784853@nixpkgs.nixlore.dev>
In-Reply-To: <89105.patch.2bde87923edf@nixpkgs.nixlore.dev>
References: <89105@nixpkgs.nixlore.dev> <89105.patch.2bde87923edf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89105#discussion_r431784853
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -27,7 +27,9 @@
>  with stdenv.lib;
>  
>  let
> -  version = "20.0.2";
> +  # Release calendar: https://www.mesa3d.org/release-calendar.html
> +  # Release frequency: https://www.mesa3d.org/releasing.html#schedule
> +  version = "20.0.7"; # Update only to the final (last planned) release (i.e. X.Y.MAX)?

@vcunat what do you think of the idea to only update to the final (last planned) release of a X.Y series?

This isn't ideal, but since we currently lack the capacity to update `mesa` [~every two weeks](https://www.mesa3d.org/releasing.html#schedule), our channels are usually delayed by a few days anyway, and this causes lots of rebuilds that sounded like an idea that might be worth a try. My hope is that the last/final release a a series would be the most bug free / well tested.
Gentoo might do this as well (https://packages.gentoo.org/packages/media-libs/mesa) but most distributions seem to package the most recent stable release.
But of course this wouldn't have to be a strict rule (sometimes we might e.g. require an update to fix other packages that run into bugs or require new features).

New features releases (new X.Y series) are available [approx. every 3 months](https://www.mesa3d.org/releasing.html#schedule) so that wouldn't be a problem for us, but it's unfortunately also a bit long.

Alternatives:
- We could follow all stable updates if testing from `@GrahamcOfBorg` would be sufficient (the build time might e.g. be sufficient for a `glxgears` test if that runs with software drivers - haven't looked into that yet).
- We keep the "random" updates (currently done) - i.e. someone updates `mesa` whenever they feel like the package is too outdated
- We create a team for `mesa` and rotate for each update

**Edit:** Maybe I should also create an issue for this question?
