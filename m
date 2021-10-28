From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrpp: enable on darwin
Date: Thu, 28 Oct 2021 21:52:00 +0000
Message-ID: <143374.rc738800285@nixpkgs.nixlore.dev>
In-Reply-To: <143374.rc738744018@nixpkgs.nixlore.dev>
References: <143374@nixpkgs.nixlore.dev> <143374.rc738744018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143374#discussion_r738800285
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrpp/default.nix b/pkgs/applications/radio/sdrpp/default.nix
> @@ -44,14 +44,15 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      substituteInPlace CMakeLists.txt \
> -      --replace "/usr" $out
> +      --replace "set(CMAKE_INSTALL_PREFIX" "#set(CMAKE_INSTALL_PREFIX"

Hm, that's strange...
It just comments out hardcoded CMAKE_INSTALL_PREFIX:
```
if (${CMAKE_SYSTEM_NAME} MATCHES "Darwin")
    set(CMAKE_INSTALL_PREFIX "/usr/local")
else()
    set(CMAKE_INSTALL_PREFIX "/usr")
endif()
```
and let `cmakeConfigurePhase` do the job:
https://github.com/NixOS/nixpkgs/blob/3d29e432018ea74bb54eea4b6d475f74dfb00568/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L34
