From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpfm: Fix windows build
Date: Sat, 02 Sep 2023 22:01:49 +0000
Message-ID: <252982.rc1314007039@nixpkgs.nixlore.dev>
In-Reply-To: <252982@nixpkgs.nixlore.dev>
References: <252982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252982#discussion_r1314007039
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23507,7 +23507,9 @@ with pkgs;
>  
>    libpaper = callPackage ../development/libraries/libpaper { };
>  
> -  libpfm = callPackage ../development/libraries/libpfm { };
> +  libpfm = callPackage ../development/libraries/libpfm {
> +    inherit (windows) libgnurx;

Use windows directly instead of inheriting
