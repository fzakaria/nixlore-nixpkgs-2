From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openxray: 1144-december-2021-rc1 -> 2188-november-2023-rc1
Date: Sat, 04 Nov 2023 13:53:53 +0000
Message-ID: <244426.rc1382398953@nixpkgs.nixlore.dev>
In-Reply-To: <244426.rc1382390338@nixpkgs.nixlore.dev>
References: <244426@nixpkgs.nixlore.dev> <244426.rc1382390338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244426#discussion_r1382398953
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openxray/default.nix b/pkgs/games/openxray/default.nix
> @@ -49,20 +52,30 @@ stdenv.mkDerivation rec {
>    cmakeBuildType = "RelWithDebInfo";
>    dontStrip = true;
>  
> +  makeWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
> +    # Needed because of dlopen module loading code

I think just setting `dontPatchELF = true` so it doesn't strip away `$out/lib` from the RPATHs prolly works better, will do that instead.
