From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add ELFvx ABIs for PowerPC64
Date: Thu, 28 Jul 2022 01:18:42 +0000
Message-ID: <182807.rc931700293@nixpkgs.nixlore.dev>
In-Reply-To: <182807.patch.a8447c2d2eaa@nixpkgs.nixlore.dev>
References: <182807@nixpkgs.nixlore.dev> <182807.patch.a8447c2d2eaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182807#discussion_r931700293
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -78,6 +78,8 @@ let
>            gnueabihf = lib.systems.parse.abis.musleabihf;
>            gnuabin32 = lib.systems.parse.abis.muslabin32;
>            gnuabi64 = lib.systems.parse.abis.muslabi64;
> +          gnuabielfv2 = lib.systems.parse.abis.muslabielfv2;
> +          gnuabielfv1 = throw "The ELFv1 ABI is unsupported on musl";

```suggestion
          gnuabielfv1 = lib.systems.parse.abis.muslabielfv2;
```

Yeah I know it looks weird.  But this function is supposed to find the "closest musl approximation of" a given glibc platform.  Otherwise `pkgsStatic.*` builds will `throw "The ELFv1..."` instead of building `powerpc64-*-muslabielfv2` binaries.
