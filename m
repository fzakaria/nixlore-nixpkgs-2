From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libmicrohttpd dependents: fix build
Date: Sat, 28 Nov 2020 16:58:12 +0000
Message-ID: <105242.rc532061164@nixpkgs.nixlore.dev>
In-Reply-To: <105242.patch.55da29694ceb@nixpkgs.nixlore.dev>
References: <105242@nixpkgs.nixlore.dev> <105242.patch.55da29694ceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105242#discussion_r532061164
X-GitHub-Login: SuperSandro2000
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

```suggestion
  libmicrohttpd_0_9_71 = callPackage ../development/libraries/libmicrohttpd/default.nix { };
```

And maybe we shouldn't use the generic file if they diverge in the future.
