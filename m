From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapbox-gl-native: use upstream version plus patch
Date: Sat, 20 Mar 2021 23:01:56 +0000
Message-ID: <117052.rc598170523@nixpkgs.nixlore.dev>
In-Reply-To: <117052.patch.42f157fd07d8@nixpkgs.nixlore.dev>
References: <117052@nixpkgs.nixlore.dev> <117052.patch.42f157fd07d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117052#discussion_r598170523
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mapbox-gl-native/default.nix b/pkgs/development/libraries/mapbox-gl-native/default.nix
> @@ -1,20 +1,38 @@
> [...]
> +    rev = "maps-v${version}";
> +    sha256 = "027rw23yvd5a6nl9b5hsanddc44nyb17l2whdcq9fxb9n6vcda4c";
>      fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "add-support-for-using-qmapboxgl-as-proper-cmake-dependency.patch";

This commit is actually called "Add support for qmapboxgl installation"

I think we should also add ["add-support-for-using-qmapboxgl-as-proper-cmake-dependency"](https://github.com/mapbox/mapbox-gl-native/pull/16591/commits/ab27b9b8207754ef731b588d187c470ffb084455) from the same PR as the first patch too: with it, I believe we'll be able to update to the latest mapbox-gl-qml version, switch to building mapbox-gl-qml with cmake and drop some hacks.
