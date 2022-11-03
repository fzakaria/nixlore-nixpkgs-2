From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: add aarch64-darwin support
Date: Thu, 03 Nov 2022 18:44:20 +0000
Message-ID: <196133.rc1013281508@nixpkgs.nixlore.dev>
In-Reply-To: <196133.patch.cd09fd59c704@nixpkgs.nixlore.dev>
References: <196133@nixpkgs.nixlore.dev> <196133.patch.cd09fd59c704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196133#discussion_r1013281508
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -33,12 +33,18 @@
> [...]
>    drvName = "flutter-${version}";
>    flutter = stdenv.mkDerivation {
>      name = "${drvName}-unwrapped";
>  
> +    nativeBuildInputs = []
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      darwin.DarwinTools
> +    ];

```suggestion
    nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
      darwin.DarwinTools
    ];
```
