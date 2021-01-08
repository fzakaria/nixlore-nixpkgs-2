From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ajour: init at 0.6.3
Date: Fri, 08 Jan 2021 03:46:50 +0000
Message-ID: <108738.rc553725594@nixpkgs.nixlore.dev>
In-Reply-To: <108738.patch.0ffffcc5da73@nixpkgs.nixlore.dev>
References: <108738@nixpkgs.nixlore.dev> <108738.patch.0ffffcc5da73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108738#discussion_r553725594
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/ajour/default.nix b/pkgs/tools/games/ajour/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    expat
> +    openssl
> +    xorg.libxcb
> +    x11
> +  ];

`x11` is an alias to `xlibsWrapper`, which should be avoided:

```nix
  # Avoid using this. It isn't really a wrapper anymore, but we keep the name.
  xlibsWrapper = callPackage ../development/libraries/xlibs-wrapper {
    packages = [
      freetype fontconfig xorg.xorgproto xorg.libX11 xorg.libXt
      xorg.libXft xorg.libXext xorg.libSM xorg.libICE
    ];
  };
```

Should use `freetype` & `libX11` directly instead:

```suggestion
  buildInputs = [
    expat
    freetype
    libxcb
    libX11
    openssl
  ];
```
