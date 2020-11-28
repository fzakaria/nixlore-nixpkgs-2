From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libmicrohttpd dependents: fix build
Date: Sat, 28 Nov 2020 17:02:53 +0000
Message-ID: <105242.rc532061779@nixpkgs.nixlore.dev>
In-Reply-To: <105242.rc532061164@nixpkgs.nixlore.dev>
References: <105242@nixpkgs.nixlore.dev> <105242.rc532061164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105242#discussion_r532061779
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14289,7 +14289,9 @@ in
>  
>    libmemcached = callPackage ../development/libraries/libmemcached { };
>  
> -  libmicrohttpd = callPackage ../development/libraries/libmicrohttpd { };
> +  libmicrohttpd_0_9_70 = callPackage ../development/libraries/libmicrohttpd/0.9.70.nix { };
> +  libmicrohttpd_0_9_71 = callPackage ../development/libraries/libmicrohttpd/0.9.71.nix { };

Personally a little unclear on when to use default.nix vs generic.nix in such scenarios - most libraries where the inputs and build process remains the same seem to use generic, but there are a bunch which use default as well (usually, those have varying build inputs too)

I could live with changing it back to default if people agree that's a better fit here
