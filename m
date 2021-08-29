From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hidpi: scale X11 core cursor
Date: Sun, 29 Aug 2021 06:15:31 +0000
Message-ID: <133303.c907736951@nixpkgs.nixlore.dev>
In-Reply-To: <133303@nixpkgs.nixlore.dev>
References: <133303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133303#issuecomment-907736951
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` console
font-cursor-misc> make[2]: Leaving directory '/build/font-cursor-misc-1.0.3'
font-cursor-misc> make[1]: Leaving directory '/build/font-cursor-misc-1.0.3'
font-cursor-misc> /nix/store/vh1cpdrgrbipscys6lzr0sfcamr0r2vk-builder.sh: line 10: \
/nix/store/282afm3312z6c4sj3bsfyil4jl0a80s1-font-cursor-misc-1.0.3/lib/X11/fonts/Type1/fonts.alias: \
No such file or directory
error: builder for '/nix/store/8k26b5r6g0kxkd455qifiwm9b3k8yzcc-font-cursor-misc-1.0.3.drv' failed with exit code 1
```

Looks like there's a missing `mkdir -p` before creating the `fonts.alias` file.

``` console
$ tree /nix/store/282afm3312z6c4sj3bsfyil4jl0a80s1-font-cursor-misc-1.0.3/lib/X11/fonts/
/nix/store/282afm3312z6c4sj3bsfyil4jl0a80s1-font-cursor-misc-1.0.3/lib/X11/fonts/
└── misc/
   ├── cursor.pcf.gz
   └── fonts.dir
```
