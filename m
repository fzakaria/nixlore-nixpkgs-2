From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fwupd: 1.7.2 -> 1.7.6
Date: Sat, 26 Feb 2022 13:14:29 +0000
Message-ID: <161935.rc815309859@nixpkgs.nixlore.dev>
In-Reply-To: <161935.rc815291684@nixpkgs.nixlore.dev>
References: <161935@nixpkgs.nixlore.dev> <161935.rc815291684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161935#discussion_r815309859
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -112,16 +115,18 @@ let
> [...]
>      # daemon, plug-ins and libfwupdplugin go to out
>      # CLI programs go to out
>      outputs = [ "out" "lib" "dev" "devdoc" "man" "installedTests" ];
>  
> -    src = fetchurl {
> -      url = "https://people.freedesktop.org/~hughsient/releases/fwupd-${version}.tar.xz";
> -      sha256 = "sha256-hjLfacO6/Fk4fNy1F8POMaWXoJAm5E9ZB9g4RnG5+DQ=";
> +    src = fetchFromGitHub {

> Why switch away from tarballl?

Github is the upstream VCS for fwupd (per https://fwupd.org/lvfs/docs/developers ). I think using the VCS repo rather than a tarball makes it easier for NixOS users/developers to find the upstream code.

More likely that bots will be able to propose PRs for new releases.

I'm happy to switch back to the tarball though, if you'd like.

> Also the hash is wrong.

Oops, sorry. While developing this PR, I had initially used https://github.com/fwupd/fwupd/commit/2cd58847fc456de0c6a2270e67fea2842f3c07cb as the `rev`, and set the hash to be the hash of that. When I eventually set `rev` to be a tag, I forgot to update the hash, and the Nix build cache was happy to use its cached version (rather than download the tag's copy, and alert me that the hash was different).

Fixed.
