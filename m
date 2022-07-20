From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinycc: fix for darwin
Date: Wed, 20 Jul 2022 11:10:52 +0000
Message-ID: <181990.rc925477824@nixpkgs.nixlore.dev>
In-Reply-To: <181990.rc925452585@nixpkgs.nixlore.dev>
References: <181990@nixpkgs.nixlore.dev> <181990.rc925452585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181990#discussion_r925477824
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

`callPackage` and `stdenv` under `pkgs.darwin.apple_sdk_11_0` is quite new and there is no standard way of packaging with it. Maybe I should create an issue and discuss about the best practice? Thanks for letting me know about the document!
