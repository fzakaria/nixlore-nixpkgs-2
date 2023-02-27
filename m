From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 0.16.0 -> 0.18.4
Date: Mon, 27 Feb 2023 23:29:27 +0000
Message-ID: <214799.rc1119420502@nixpkgs.nixlore.dev>
In-Reply-To: <214799.patch.34b27d45c174@nixpkgs.nixlore.dev>
References: <214799@nixpkgs.nixlore.dev> <214799.patch.34b27d45c174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214799#discussion_r1119420502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39142,7 +39144,10 @@ with pkgs;
>  
>    stayrtr = callPackage ../servers/stayrtr {};
>  
> -  sunshine = callPackage ../servers/sunshine {};
> +  sunshine = callPackage ../servers/sunshine {
> +    ffmpeg_5-full = ffmpeg_5-full.override { nv-codec-headers = nv-codec-headers-11; };
> +    libcbs = callPackage ../servers/sunshine/libcbs.nix { };

We should make this accessible to all packages or move it into the sunshine file.
