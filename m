From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] embree: 3.11.0 -> 3.12.0
Date: Tue, 06 Oct 2020 14:31:31 +0000
Message-ID: <99728.rc500336148@nixpkgs.nixlore.dev>
In-Reply-To: <99728.patch.436be88e13fc@nixpkgs.nixlore.dev>
References: <99728@nixpkgs.nixlore.dev> <99728.patch.436be88e13fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99728#discussion_r500336148
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/embree/default.nix b/pkgs/development/libraries/embree/default.nix
> @@ -24,8 +24,14 @@ stdenv.mkDerivation rec {
>      "-DEMBREE_RAY_MASK=ON"
>    ];
>  
> +  patchPhase = ''
> +    substituteInPlace common/math/math.h --replace 'defined(__MACOSX__) && !defined(__INTEL_COMPILER)' 0
> +    substituteInPlace common/math/math.h --replace 'defined(__WIN32__) || defined(__FreeBSD__)' 1

```suggestion
    substituteInPlace common/math/math.h --replace 'defined(__WIN32__) || defined(__FreeBSD__)' 'defined(__WIN32__) || defined(__FreeBSD__) || defined(__MACOSX__)'
```

We have `sincosf` on linux.
