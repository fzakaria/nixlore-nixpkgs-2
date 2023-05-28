From: "joachimschmidt557" <joachimschmidt557@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clblast: init at 1.5.3
Date: Sun, 28 May 2023 18:33:21 +0000
Message-ID: <232897.rc1208621108@nixpkgs.nixlore.dev>
In-Reply-To: <232897.rc1208615682@nixpkgs.nixlore.dev>
References: <232897@nixpkgs.nixlore.dev> <232897.rc1208615682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232897#discussion_r1208621108
X-GitHub-Login: joachimschmidt557
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/clblast/default.nix b/pkgs/development/libraries/science/math/clblast/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    rev = version;
> +    hash = "sha256-1FNt+lVt8AMkkEtkP61ND2ZmsMJ3ZuU2m2yIUt51mSg=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace clblast.pc.in \
> +      --replace "\''${prefix}/" "" \
> +      --replace "\''${exec_prefix}/" "" \

It does:

```
joachim@dustbowl ~/s/n/result> pwd
/home/joachim/src/nixpkgs-clblast/result
joachim@dustbowl ~/s/n/result> cat lib/pkgconfig/clblast.pc
prefix=/nix/store/c8g193qg06crwmzlnmsd8xnfmyx88bjy-clblast-1.5.3
exec_prefix=${prefix}
includedir=/nix/store/c8g193qg06crwmzlnmsd8xnfmyx88bjy-clblast-1.5.3/include
libdir=/nix/store/c8g193qg06crwmzlnmsd8xnfmyx88bjy-clblast-1.5.3/lib

Name: CLBlast
Description: CLBlast is a modern, lightweight, performant and tunable OpenCL BLAS library written in C++11
Version: 1.5.3
Libs: -L${libdir} -lclblast
Cflags: -I${includedir}
joachim@dustbowl ~/s/n/result> 
```

`${prefix}` has been removed from `includedir`; `${exec_prefix}` has been removed from `libdir`.
