From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roam-research: add aarch64-darwin and x86_64-darwin support
Date: Sun, 01 Oct 2023 10:35:17 +0000
Message-ID: <258236.rc1342114420@nixpkgs.nixlore.dev>
In-Reply-To: <258236.rc1342020725@nixpkgs.nixlore.dev>
References: <258236@nixpkgs.nixlore.dev> <258236.rc1342020725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258236#discussion_r1342114420
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12593,7 +12593,10 @@ with pkgs;
>  
>    rnv = callPackage ../tools/text/xml/rnv { };
>  
> -  roam-research = callPackage ../applications/office/roam-research { };
> +  # Using import because otherwise `.override` would override the `default.nix` arguments.
> +  roam-research = import ../applications/office/roam-research {
> +      inherit stdenv callPackage;
> +    };

Yes, please.
