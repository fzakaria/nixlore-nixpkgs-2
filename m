From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] buildGo{Package,Module}: set trimpath in GOFLAGS
Date: Sun, 15 Nov 2020 02:24:30 +0000
Message-ID: <102986.rc523642694@nixpkgs.nixlore.dev>
In-Reply-To: <102986.patch.05a731d614b0@nixpkgs.nixlore.dev>
References: <102986@nixpkgs.nixlore.dev> <102986.patch.05a731d614b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102986#discussion_r523642694
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/direnv/default.nix b/pkgs/tools/misc/direnv/default.nix
> @@ -18,6 +18,11 @@ buildGoModule rec {
>      stdenv.lib.optionalString (!stdenv.hostPlatform.isWindows)
>      "${bash}/bin/bash";
>  
> +  # fix hardcoded GOFLAGS in makefile
> +  postPatch = ''
> +    substituteInPlace GNUmakefile --replace "export GOFLAGS=-mod=vendor" ""
> +  '';

```suggestion
```
