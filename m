From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix for darwin build.
Date: Tue, 08 Nov 2022 20:29:23 +0000
Message-ID: <200145.rc1017084201@nixpkgs.nixlore.dev>
In-Reply-To: <200145.rc1017074722@nixpkgs.nixlore.dev>
References: <200145@nixpkgs.nixlore.dev> <200145.rc1017074722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200145#discussion_r1017084201
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/uhdm/default.nix b/pkgs/applications/science/logic/uhdm/default.nix
> @@ -33,12 +48,6 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  prePatch = ''
> -    substituteInPlace CMakeLists.txt --replace \
> -    'capnp compile' \
> -    'capnp compile --src-prefix=''${GENDIR}/..'
> -  '';
> -

This has been [fixed upstream](https://github.com/chipsalliance/UHDM/commit/9cd249e72f8afdd27180eda34dc77edb95da8894)
