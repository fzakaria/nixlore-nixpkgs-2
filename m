From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sigtool: 4a3719b4 -> 2a13539d
Date: Fri, 24 Sep 2021 02:40:21 +0000
Message-ID: <138453.c926299109@nixpkgs.nixlore.dev>
In-Reply-To: <138453@nixpkgs.nixlore.dev>
References: <138453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138453#issuecomment-926299109
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried bumping clang to clang_11 (with `stdenv = llvmPackages_11.stdenv`), and instead it fails with:
```
/tmp/nix-build-sigtool.drv-0/sigtool/commands.cpp:246:39: error: 'path' is unavailable: introduced in macOS 10.15
        identifier = std::filesystem::path(filename).filename();
                                      ^
/nix/store/il5fdxk3g9rhm2x6bvycw26qlr8aidy1-libcxx-11.1.0-dev/include/c++/v1/filesystem:738:24: note: 'path' has been explicitly marked unavailable here
class _LIBCPP_TYPE_VIS path {
```
Which made me think it would be easier to remove the one line that used it.
