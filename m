From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrpp: enable on darwin
Date: Thu, 28 Oct 2021 20:22:54 +0000
Message-ID: <143374.rc738744018@nixpkgs.nixlore.dev>
In-Reply-To: <143374.patch.049264c39b15@nixpkgs.nixlore.dev>
References: <143374@nixpkgs.nixlore.dev> <143374.patch.049264c39b15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143374#discussion_r738744018
X-GitHub-Login: markuskowa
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

That seems to break the linux build.
