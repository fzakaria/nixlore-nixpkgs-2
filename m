From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libmicrohttpd dependents: fix build
Date: Sun, 29 Nov 2020 03:26:59 +0000
Message-ID: <105242.rc532148917@nixpkgs.nixlore.dev>
In-Reply-To: <105242.rc532061164@nixpkgs.nixlore.dev>
References: <105242@nixpkgs.nixlore.dev> <105242.rc532061164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105242#discussion_r532148917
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

microhttpd doesn't see a whole lot of development - personally, I'd leave the generic derivation for now - the dependencies haven't really changed in a while.

If they do diverge, we could split it up, but I don't see a point in preemptively adding in extra things we may not need by splitting it up now
