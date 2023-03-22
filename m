From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Wed, 22 Mar 2023 21:06:45 +0000
Message-ID: <222273.rc1145409066@nixpkgs.nixlore.dev>
In-Reply-To: <222273.patch.632cff6fcef0@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.patch.632cff6fcef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1145409066
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -0,0 +1,199 @@
> [...]
> +  propagatedBuildInputs = [
> +    filelock
> +  ];
> +
> +
> +  # Avoid GLIBCXX mismatch with other cuda-enabled python packages
> +  env.CC = "${backendStdenv.cc}/bin/cc";
> +  env.CXX = "${backendStdenv.cc}/bin/c++";

Hmm, as @katanallama notes in https://github.com/NixOS/nixpkgs/pull/221652, the simple `CC=` CXX=` didn't prevent `libtriton.so` linking against gcc12's libstdc++:

```
❯ patchelf  --print-rpath result/lib/python3.10/site-packages/triton/_C/libtriton.so
/nix/store/rg9b3w1rqm7b5cwr9g8d0z6jii1g462n-zlib-1.2.13/lib:/nix/store/q75826qw95k82qkmqnj3haw63zp73w2g-ncurses-6.4/lib:/nix/store/8bmp6r3a0xfha3wj36phlc47clh9w81l-glibc-2.35-224/lib:/nix/store/wvm2hvqdbbsp1f11463mrw8nyv678ipm-gcc-12.2.0-lib/lib
```

I remember that https://github.com/NixOS/nixpkgs/pull/173411 helps, but I'm forgetting now how we addressed this in torchvision&c
