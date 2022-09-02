From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] potreeconverter: init at unstable-2022-08-04
Date: Fri, 02 Sep 2022 10:31:38 +0000
Message-ID: <189305.rc961536374@nixpkgs.nixlore.dev>
In-Reply-To: <189305.rc960998487@nixpkgs.nixlore.dev>
References: <189305@nixpkgs.nixlore.dev> <189305.rc960998487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189305#discussion_r961536374
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/potreeconverter/default.nix b/pkgs/applications/graphics/potreeconverter/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      --replace "find_package(TBB REQUIRED)" ""
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/lib
> +    mv liblaszip.so $out/lib
> +    mv PotreeConverter $out/bin

> -Dm655 for everything else


`644` for everything else

![image](https://user-images.githubusercontent.com/9866621/188120563-ede10a33-5c61-4881-891c-dc53d3c1d1c9.png)

![image](https://user-images.githubusercontent.com/9866621/188120657-face5282-436b-41d3-a560-d8a7aba8e37d.png)

And as mentioned, post build it will be normalized to 0444 or 0555. if you use 755 and 655 every file will end up just 555 executable
