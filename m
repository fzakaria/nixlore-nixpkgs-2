From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vapoursynth: add withPlugins interface
Date: Sun, 21 Feb 2021 16:53:52 +0000
Message-ID: <110365.rc579834248@nixpkgs.nixlore.dev>
In-Reply-To: <110365.patch.c373e6ddb267@nixpkgs.nixlore.dev>
References: <110365@nixpkgs.nixlore.dev> <110365.patch.c373e6ddb267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110365#discussion_r579834248
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vapoursynth/default.nix b/pkgs/development/libraries/vapoursynth/default.nix
> @@ -36,12 +41,17 @@ stdenv.mkDerivation rec {
> [...]
>      # If vapoursynth is added to the build inputs of mpv and then
>      # used in the wrapping of it, we want to know once inside the
>      # wrapper, what python3 version was used to build vapoursynth so
>      # the right python3.sitePackages will be used there.
>      inherit python3;
> +
> +    withPlugins = import ./plugin-interface.nix {
> +      inherit lib python3 buildEnv writeText concatMapStringsSep runCommandCC

`concatMapStringsSep` is inside `lib`, you can avoid passing it separately if you use `lib.concatMapStringsSep`.
