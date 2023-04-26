From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex: allow use on non-x86 platforms
Date: Wed, 26 Apr 2023 19:58:08 +0000
Message-ID: <132963.rc1178336119@nixpkgs.nixlore.dev>
In-Reply-To: <132963.patch.d48f6467e223@nixpkgs.nixlore.dev>
References: <132963@nixpkgs.nixlore.dev> <132963.patch.d48f6467e223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132963#discussion_r1178336119
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9444,7 +9444,9 @@ with pkgs;
>    inherit (callPackage ../servers/plik { })
>      plik plikd;
>  
> -  plex = callPackage ../servers/plex { };
> +  plex = callPackage ../servers/plex {
> +    buildFHSUserEnv = buildFHSUserEnvBubblewrap;

@jonringer Do you remember why you did this, instead of just updating the reference in the Plex package itself?
