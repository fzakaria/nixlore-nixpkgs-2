From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: fix pkg-config include directory
Date: Fri, 22 Jan 2021 10:57:23 +0000
Message-ID: <108890.rc562552928@nixpkgs.nixlore.dev>
In-Reply-To: <108890.rc562520316@nixpkgs.nixlore.dev>
References: <108890@nixpkgs.nixlore.dev> <108890.rc562520316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108890#discussion_r562552928
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
> @@ -16,11 +16,9 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  preConfigure = ''
> -    substituteInPlace loader/vulkan.pc.in \
> -      --replace 'includedir=''${prefix}/include' 'includedir=${vulkan-headers}/include' \
> -      --replace 'libdir=''${exec_prefix}/@CMAKE_INSTALL_LIBDIR@' 'libdir=@CMAKE_INSTALL_LIBDIR@'
> -  '';
> +  # Set CMAKE_INSTALL_INCLUDEDIR to the vulkan-headers directory
> +  include = vulkan-headers;

You are right, setting `cmakeFlags` is enough to change the install path. I have tried to do this the first time, but I must have checked the `vulkan.pc` in a outdated `result-dev` link or something, because it didn't work for me. Therefore I came up with this hack.

I will update the PR.
