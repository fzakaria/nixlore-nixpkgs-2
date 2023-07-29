From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: build with GCC 13 for loongarch64
Date: Sat, 29 Jul 2023 20:05:47 +0000
Message-ID: <239745.c1656865875@nixpkgs.nixlore.dev>
In-Reply-To: <239745@nixpkgs.nixlore.dev>
References: <239745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239745#issuecomment-1656865875
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer to upgrade the stdenv of loongarch64  to GCC 13 instead of specifying the use of gcc13Stdenv when compiling Linux kernels.

As a new architecture, loongarch64 can undoubtedly get new feature support by using the new version of gcc


[In a blog of loongson community developer](https://blog.xen0n.name/posts/tinkering/loongarch-faq/) recommends using the 13.0.0 snapshot release for new psABI support. (It should be noted that this blog is updated in 2022-11)

In practice, [loongarchlinux](https://loongarchlinux.org) as a distribution specifically designed for loongarch, uses GCC 13 and does not provide GCC 12 or any older versions.

The requirement of using GCC >= 13 for Linux kernels indicates that we need to upgrade the gcc in stdenv as well.
