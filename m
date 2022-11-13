From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bobcat: Fix build on aarch64-linux
Date: Sun, 13 Nov 2022 17:05:18 +0000
Message-ID: <201003.rc1020935184@nixpkgs.nixlore.dev>
In-Reply-To: <201003.rc1020919893@nixpkgs.nixlore.dev>
References: <201003@nixpkgs.nixlore.dev> <201003.rc1020919893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201003#discussion_r1020935184
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bobcat/default.nix b/pkgs/development/libraries/bobcat/default.nix
> @@ -24,6 +24,9 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      substituteInPlace INSTALL.im --replace /usr $out
>      patchShebangs .
> +  '' + lib.optionalString (with stdenv.targetPlatform; isAarch64 && isLinux) ''
> +    # have to link to static gcc lib on aarch64-linux explicitly
> +    substituteInPlace icmake/libraries --replace 'g_sharedLibReq' 'g_sharedLibReq + " -lgcc"'

I had another problem where the `$NIX_*` variables didn't work, so I was probably reluctant to apply them here... Fixed now.
