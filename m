From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Tue, 18 Jul 2023 05:45:39 +0000
Message-ID: <235024.rc1266250534@nixpkgs.nixlore.dev>
In-Reply-To: <235024.rc1266058148@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.rc1266058148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1266250534
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jsoncpp/default.nix b/pkgs/development/libraries/jsoncpp/default.nix
> @@ -40,17 +40,18 @@ stdenv.mkDerivation rec {
> [...]
> +    ++ lib.optional ((stdenv.buildPlatform != stdenv.hostPlatform) || secureMemory) "-DJSONCPP_WITH_TESTS=OFF";
> 
>    # this is fixed and no longer necessary in 1.9.5 but there they use
>    # memset_s without switching to a different c++ standard in the cmake files
>    postInstall = lib.optionalString enableStatic ''
> +    cp lib/libjsoncpp.a "$out/lib/libjsoncpp_static.a"
>      (cd $out/lib && ln -sf libjsoncpp_static.a libjsoncpp.a)
>    '';

Ok, i understand why the comment seems incomprehensible now, as i have a bit timely distance to it myself. :D 

Looking at the latest version of jsoncpp, they are no longer giving the static version of jsoncpp a `_static` filename suffix. This was a very bad idea anyway, so they stopped doing that. (It's only done for MSVC builds).

I think in the current version, you don't need this `cp`/`ln` dance any longer and static linking will just work out of the box.

So please just drop these lines. I am sure we were on an earlier version of jsoncpp when i wrote them.
