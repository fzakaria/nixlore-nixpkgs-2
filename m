From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] randomx: 1.1.9 -> 1.1.10
Date: Mon, 15 Aug 2022 02:36:00 +0000
Message-ID: <186623.rc945390626@nixpkgs.nixlore.dev>
In-Reply-To: <186623.rc945267661@nixpkgs.nixlore.dev>
References: <186623@nixpkgs.nixlore.dev> <186623.rc945267661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186623#discussion_r945390626
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20994,7 +20994,7 @@ with pkgs;
>  
>    qgnomeplatform = libsForQt5.callPackage ../development/libraries/qgnomeplatform { };
>  
> -  randomx = callPackage ../development/libraries/randomx { };
> +  randomx = darwin.apple_sdk_11_0.callPackage ../development/libraries/randomx { };

Not that it's your fault, but I don't really like this design: a particular platform shouldn't "take over" the package definition, also it seems it doesn't compose.
