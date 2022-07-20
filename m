From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinycc: fix for darwin
Date: Wed, 20 Jul 2022 10:40:17 +0000
Message-ID: <181990.rc925452585@nixpkgs.nixlore.dev>
In-Reply-To: <181990.patch.1a4fed1574b3@nixpkgs.nixlore.dev>
References: <181990@nixpkgs.nixlore.dev> <181990.patch.1a4fed1574b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181990#discussion_r925452585
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14344,7 +14344,7 @@ with pkgs;
>      gconf = gnome2.GConf;
>    };
>  
> -  tinycc = callPackage ../development/compilers/tinycc { };
> +  tinycc = darwin.apple_sdk_11_0.callPackage ../development/compilers/tinycc { };

```suggestion
  tinycc = callPackage ../development/compilers/tinycc {
    stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
  };
```

I'm afraid that it's not a good practice to build everything on `darwin.apple_sdk_11_0.stdenv` even when you're not on darwin.
