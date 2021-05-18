From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt-build-tools: fix darwin detection
Date: Tue, 18 May 2021 09:08:30 +0000
Message-ID: <123400.rc634191471@nixpkgs.nixlore.dev>
In-Reply-To: <123400.patch.be294b673de2@nixpkgs.nixlore.dev>
References: <123400@nixpkgs.nixlore.dev> <123400.patch.be294b673de2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123400#discussion_r634191471
X-GitHub-Login: SuperSandro2000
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

```suggestion
  postPatch = ''
    substituteInPlace cmake/modules/LXQtCompilerSettings.cmake \
      --replace AppleClang Clang
  '';
```

Otherwise we might miss it when updating on Linux.
