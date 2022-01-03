From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains.jdk-bin: init at 1751.21
Date: Mon, 03 Jan 2022 07:10:38 +0000
Message-ID: <152723.rc777317606@nixpkgs.nixlore.dev>
In-Reply-To: <152723.patch.46e2832977e8@nixpkgs.nixlore.dev>
References: <152723@nixpkgs.nixlore.dev> <152723.patch.46e2832977e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152723#discussion_r777317606
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25769,7 +25769,9 @@ with pkgs;
>      vmopts = config.jetbrains.vmopts or null;
>      jdk = jetbrains.jdk;
>    }) // {
> -    jdk = callPackage ../development/compilers/jetbrains-jdk {  };
> +    sourcebuild = callPackage ../development/compilers/jetbrains-jdk/default.nix {  };
> +    prebuild = callPackage ../development/compilers/jetbrains-jdk/prebuild.nix {  };

Our usual language for this is "build vs binary", so:
```suggestion
    jdk-bin = callPackage ../development/compilers/jetbrains-jdk/bin.nix {  };
```
