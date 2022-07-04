From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] qt4: remove
Date: Mon, 04 Jul 2022 20:06:10 +0000
Message-ID: <174634.rc913250437@nixpkgs.nixlore.dev>
In-Reply-To: <174634@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634#discussion_r913250437
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/smartdeblur/default.nix b/pkgs/applications/graphics/smartdeblur/default.nix
> @@ -1,24 +1,26 @@
> [...]
> +  nativeBuildInputs = [ qmake ];
> +  buildInputs = [ qtbase fftw ];
>  
> -  cmakeFlags = [ "-DUSE_SYSTEM_FFTW=ON" ];
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ./SmartDeblur $out/bin
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm755 ./SmartDeblur -t $out/bin
    runHook postInstall
  '';
```
