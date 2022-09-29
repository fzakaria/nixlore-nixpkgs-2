From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: usability improvements and cleanup
Date: Thu, 29 Sep 2022 15:56:13 +0000
Message-ID: <191718.rc983728223@nixpkgs.nixlore.dev>
In-Reply-To: <191718.rc975114601@nixpkgs.nixlore.dev>
References: <191718@nixpkgs.nixlore.dev> <191718.rc975114601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191718#discussion_r983728223
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -55,12 +63,33 @@ rec {
> [...]
>        inherit name extraPkgs;
> -      src = extract { inherit name src; };
> +      src = extracted;
> +
> +      extraInstallCommands = args.extraInstallCommands or ''
> +        # Dont include the version number in the binary name
> +        if [ -f "$out/bin/${name}" ]; then
> +          mv "$out/bin/${name}" "$out/bin/${lib.getName name}"

I do think having support for just `name` is valuable, a project might use `wrapType2` in a flake or something where an explicit version is not really useful. 

I believe the issue here is that `buildFhsUserEnv` only takes `name` instead of `pname` and `version`, which it bases the binary name off of. Using `name = lib.getName name` in the call to it (see `wrapAppImage`) breaks almost all existing derivations since they manually move the binary to a non-versioned path. That is why I opted to use check for it in bash only if `extraInstallCommands` isn't set.

I've added a comment just now explaining that this could be done better.
