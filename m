From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc wrapper: fix a minor problem in cc-wrapper
Date: Thu, 05 Jan 2023 10:21:01 +0000
Message-ID: <169327.c1372031490@nixpkgs.nixlore.dev>
In-Reply-To: <169327@nixpkgs.nixlore.dev>
References: <169327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169327#issuecomment-1372031490
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 

I made two changes after your last review.

1. I changed clang-tools' wrapper to make it work with `-cxx-isystem`.
2. I added `-cxx-isystem` to `libcxx-cxxflags` instead of `libc-clags`. I said "we don't need to manual test for language then adding -isystem flag in wrapper, just use -cxx-isystem" in original PR, it' wrong. Language detection in wrapper is necesarry if we want `-nostdinc++` and `-nostdinc` flags work properly, therefore `-cxx-isystem` should be added to `libcxx-cxxflags`.

Now I have tested rust-bindgen, clang-tools and ccls: I test rust-bingen by using it generate a hpp file containing iostream, test clang-tools and ccls by using them as language server in editor (neovim) and test if they can find c++ header correctly. All of them work well. 

In summary, this PR made two changes:

1. When cc-wrapper tests languages, it only tests -x c++ flag but ignoring the -xc++ flag. I add the case.
2. change `-isystem` flag for c++ header to `-cxx-isystem`.
