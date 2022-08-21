From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: detect libc location at runtime
Date: Sun, 21 Aug 2022 17:27:50 +0000
Message-ID: <181431.c1221588405@nixpkgs.nixlore.dev>
In-Reply-To: <181431@nixpkgs.nixlore.dev>
References: <181431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181431#issuecomment-1221588405
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is probably a `pkgsLLVM.llvmPackages.compiler-rt`:

```
CMake Error at /nix/store/xjg2fzw513iig1cghd4mvcq5fh2cyv4y-cmake-3.24.0/share/cmake-3.24/Modules/Platform/UnixPaths.cmake:53 (file):
  file STRINGS file
  "/nix/store/4hiy0nfv99gsfc1hyss3rcl3sn6panmc-x86_64-unknown-linux-gnu-clang-wrapper-11.1.0/nix-support/orig-libc-dev"
  cannot be read.
```

Where we fail to read `orig-libc-dev`. /cc @stephank
