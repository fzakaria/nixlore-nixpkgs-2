From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages: Introduce overrides
Date: Wed, 05 Apr 2023 20:12:02 +0000
Message-ID: <224845.rc1158964700@nixpkgs.nixlore.dev>
In-Reply-To: <224845.patch.da35fafa08de@nixpkgs.nixlore.dev>
References: <224845@nixpkgs.nixlore.dev> <224845.patch.da35fafa08de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224845#discussion_r1158964700
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
> @@ -1,2 +1,51 @@
> [...]
> +  imlib2 = addToBuildInputsWithPkgConfig pkgs.imlib2;
> +  magic = addToBuildInputs pkgs.file;
> +  mdh = addToBuildInputs pkgs.pcre;
> +  nanomsg = addToBuildInputs pkgs.nanomsg;
> +  openssl = addToBuildInputs pkgs.openssl;
> +  rocksdb = addToBuildInputs pkgs.rocksdb;
> +  sdl-base = addToBuildInputs pkgs.SDL;
> +  sdl2 = addToBuildInputs pkgs.SDL2;

I guess something similar to this should also work:

```suggestion
  sdl2 = addToPropagatedBuildInputs pkgs.SDL2;
  sdl2-image = addToBuildInputs pkgs.SDL2_image;
  sdl2-ttf = addToBuildInputs pkgs.SDL2_ttf;
```
