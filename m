From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asio: 1.12 -> 1.16
Date: Thu, 18 Jun 2020 20:47:32 +0000
Message-ID: <90098.rc442493442@nixpkgs.nixlore.dev>
In-Reply-To: <90098.patch.a9a0e6458b96@nixpkgs.nixlore.dev>
References: <90098@nixpkgs.nixlore.dev> <90098.patch.a9a0e6458b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90098#discussion_r442493442
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11285,9 +11285,9 @@ in
>  
>    assimp = callPackage ../development/libraries/assimp { };
>  
> -  asio = asio_1_12;
> +  asio = asio_1_16;
>    asio_1_10 = callPackage ../development/libraries/asio/1.10.nix { };
> -  asio_1_12 = callPackage ../development/libraries/asio/1.12.nix { };
> +  asio_1_16 = callPackage ../development/libraries/asio/1.16.nix { };

Might as well drop the `asio_1_16` attribute. Out-of-tree expressions can always check `asio.version` if they need to.
```suggestion
  asio = callPackage ../development/libraries/asio/1.16.nix { };
```
