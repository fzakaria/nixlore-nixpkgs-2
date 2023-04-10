From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-yubikey: 0.3.3 -> 0.4.0
Date: Mon, 10 Apr 2023 01:38:21 +0000
Message-ID: <225421.rc1161374959@nixpkgs.nixlore.dev>
In-Reply-To: <225421.rc1161371124@nixpkgs.nixlore.dev>
References: <225421@nixpkgs.nixlore.dev> <225421.rc1161371124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225421#discussion_r1161374959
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

This doesn't replace your changes inside the package file, it replaces the calling function. As the manual says:

> x86_64-darwin uses the 10.12 SDK by default, but some software is not compatible with that version of the SDK. In that case, the 11.0 SDK used by aarch64-darwin is available for use on x86_64-darwin.
