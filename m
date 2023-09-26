From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.yajl
Date: Tue, 26 Sep 2023 14:15:24 +0000
Message-ID: <257241.c1735633391@nixpkgs.nixlore.dev>
In-Reply-To: <257241@nixpkgs.nixlore.dev>
References: <257241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257241#issuecomment-1735633391
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the problem is that yajl always compiles both the shared and static library as `libyajl.so` and `libyajl_s.a`. The `pkgsStatic` stdenv breaks the compilation of the shared library resulting in this failure.

@NixOS/static is there an easy fix or does this require patches for the cmake definitions?
