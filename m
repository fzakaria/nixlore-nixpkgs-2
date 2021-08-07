From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex: allow use on non-x86 platforms
Date: Sat, 07 Aug 2021 10:36:54 +0000
Message-ID: <132963.rc684616787@nixpkgs.nixlore.dev>
In-Reply-To: <132963.patch.d6915ebb3f50@nixpkgs.nixlore.dev>
References: <132963@nixpkgs.nixlore.dev> <132963.patch.d6915ebb3f50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132963#discussion_r684616787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
> @@ -23,7 +23,9 @@
>  
>  let
>    is64Bit = stdenv.hostPlatform.parsed.cpu.bits == 64;
> -  isMultiBuild  = multiPkgs != null && is64Bit;
> +
> +  # use of glibc_multi is only supported on x86_64-linux

```suggestion
  # use of glibc_multi is only supported on x86_64-linux
```
