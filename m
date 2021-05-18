From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt-build-tools: fix darwin detection
Date: Tue, 18 May 2021 09:14:05 +0000
Message-ID: <123400.rc634195649@nixpkgs.nixlore.dev>
In-Reply-To: <123400.rc634191471@nixpkgs.nixlore.dev>
References: <123400@nixpkgs.nixlore.dev> <123400.rc634191471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123400#discussion_r634195649
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/lxqt-build-tools/default.nix b/pkgs/desktops/lxqt/lxqt-build-tools/default.nix
> @@ -21,6 +22,13 @@ mkDerivation rec {
> [...]
>    };
>  
> +  # Nix clang on darwin identifies as 'Clang', not 'AppleClang'
> +  # Without this, dependants fail to link.
> +  postPatch = lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace cmake/modules/LXQtCompilerSettings.cmake \
> +      --replace AppleClang Clang
> +  '';

Updated.

I'm now a little worried in general that this kind of substitution may break something when upstream these conditions in the cmake code. Then again, that'll probably result in a broken Darwin build, or even a broken build everywhere. So I guess it's fine?
