From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wkhtmltopdf-bin: add support for Linux
Date: Fri, 15 Jul 2022 23:20:03 +0000
Message-ID: <181407.rc922573179@nixpkgs.nixlore.dev>
In-Reply-To: <181407.rc920651296@nixpkgs.nixlore.dev>
References: <181407@nixpkgs.nixlore.dev> <181407.rc920651296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181407#discussion_r922573179
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix b/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix
> @@ -1,28 +1,81 @@
> [...]
> +      (getLib gcc-unwrapped)
> +      (getLib libjpeg8)
> +      (getLib libpng)
> +    ];
> +
> +    unpackPhase = "tar -xf $src";
> +
> +    installPhase = ''

I meant an approach that's not built into mkDerivation. Something like:
```
let darwinAttrs.... linuxAttrs....
  installDirs = if isDarwin then "bin include lib share" else "usr/bin usr/include usr/lib usr/share";
in
stdenv.mkDerivation ({
...
  installPhase = ''
    runHook preInstall
    mkdir -p $out
    cp -r ${installDirs} $out/
    runHook postInstall
  '';
```
I don't know if that's better than repeating the whole installPhase twice... just something to think about.
