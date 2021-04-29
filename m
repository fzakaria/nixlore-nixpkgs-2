From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Thu, 29 Apr 2021 21:44:11 +0000
Message-ID: <116365.rc623422989@nixpkgs.nixlore.dev>
In-Reply-To: <116365.rc623369948@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev> <116365.rc623369948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#discussion_r623422989
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/singular/default.nix b/pkgs/applications/science/math/singular/default.nix
> @@ -1,57 +1,96 @@
> [...]
> +    # export-ignore" and "/doc/ export-ignore" so some directories are
> +    # not included in the tarball downloaded by fetchzip. setting
> +    # fetchSubmodules works around this by using fetchgit instead of
> +    # fetchzip.
> +    fetchSubmodules = true;
>    };
>  
> +  patches = [

Yes, agreed. Here are the things I need to do:

- [x] Ask Singular developers if aarch64 support is a goal. If so, file the vspace-related hang (https://github.com/nixos/nixpkgs/pull/116365#issuecomment-824500498). Filed issue https://github.com/Singular/Singular/issues/1117.
- File an `autoconf-archive` bug for the misbehaving cross-compilation macros (https://github.com/nixos/nixpkgs/pull/116365#issuecomment-824422802). UPDATE: I decided not to do this because this is most likely a NixOS problem, see https://github.com/NixOS/nixpkgs/issues/21751#issuecomment-996302634.
- [x] File an upstream Singular bug for docbuilding the manual without having all optional dependencies (https://github.com/nixos/nixpkgs/pull/116365#issuecomment-820814088). Filed issue https://github.com/Singular/Singular/issues/1118.
- [x] File a Singular bug about replacing the weirdly-encoded character by `@cdot{}`. Filed issue https://github.com/Singular/Singular/issues/1087.

I will tick those boxes as I do those items.
