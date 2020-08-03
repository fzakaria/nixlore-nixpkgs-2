From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: Add infrastructure for native-comp
Date: Mon, 03 Aug 2020 17:44:29 +0000
Message-ID: <93716.c668154475@nixpkgs.nixlore.dev>
In-Reply-To: <93716@nixpkgs.nixlore.dev>
References: <93716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93716#issuecomment-668154475
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@evanrelf my understanding is that you have to compile (nextstep-type) Emacs with clang on darwin because gcc hasn't caught up to the language features yet (or you'd have to build it with X11 GUI - [see](https://gist.github.com/mikroskeem/0a5c909c1880408adf732ceba6d3f9ab#gistcomment-3282250)). I think the build dependencies up to libgccjit work, except the libgccjit dynamic library is installed as `libgccjit.so.0.0.1`, not as `libgccjit.dylib`. Emacs's configure script builds the test program with `-lgccjit`, and the resulting binary (according to `otool -L` doesn't have the path to the dynamic library coded into it, and fails with "Image not found".

I guess I have to figure out how to install it as a .dylib... or something else.
