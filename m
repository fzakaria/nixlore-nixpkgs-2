From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-yubikey: 0.3.3 -> 0.4.0
Date: Mon, 10 Apr 2023 11:45:44 +0000
Message-ID: <225421.rc1161657728@nixpkgs.nixlore.dev>
In-Reply-To: <225421.rc1161371124@nixpkgs.nixlore.dev>
References: <225421@nixpkgs.nixlore.dev> <225421.rc1161371124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225421#discussion_r1161657728
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6345,9 +6345,7 @@ with pkgs;
>  
>    agebox = callPackage ../tools/security/agebox { };
>  
> -  age-plugin-yubikey = callPackage ../tools/security/age-plugin-yubikey {
> -    inherit (pkgs.darwin.apple_sdk.frameworks) Foundation PCSC;
> -  };
> +  age-plugin-yubikey = callPackage ../tools/security/age-plugin-yubikey { };

Huh? This function is used 79 times in `all-packages.nix` alone, including for quite well maintained packages such as go itself.

My understanding of this function is that it allows users on x86_64-darwin to compile the package, by explicitly including the necessary sdk_11. Without it, those users will be unable to build this package since it now depends on that version of the sdk.

My build test for x86_64-darwin was run on aarch64-darwin.
