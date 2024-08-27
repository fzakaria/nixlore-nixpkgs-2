From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang: Properly wrap clangd to make it usable
Date: Tue, 27 Aug 2024 15:36:25 +0000
Message-ID: <203434.c2312900547@nixpkgs.nixlore.dev>
In-Reply-To: <203434@nixpkgs.nixlore.dev>
References: <203434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203434#issuecomment-2312900547
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
>     # XXX: clang-tools has to come before clang to set precedence in PATH for clangd
>     clang-tools
>     clang
> ```
suuuuper thanks a lot @acidghost . woww, u just saved me soooo much of hassle. thanks a lot.

it felt like magic - i fixed the order in my `.nix` file, `F1` > `Developer: Reload window` in vscodium, and boom, all those "file not found" errors gone in a blink.

i am soo grateful to u for sharing this in such plain simple words here, and the person on nixos-discourse for sharing the link to this pr.

> ```nix
> pkgs.mkShellNoCC {
> ```
why `NoCC` one? what difference does that bring here? i am using the `clang` and not the `gcc` if that matters.

----------

[t/11268#14]: https://discourse.nixos.org/t/11268/14 "Get clangd to find standard headers in nix-shell - NixOS Discourse"
[ddg]: https://duckduckgo.com/?q=ctype.h+file+not+found+clangd+nixos&ia=web "ctype.h file not found clangd nixos"

my trail for coming here (for my own records):
* [t/11268#14] on nixos-discourse <- [ddg] search for "file not find clangd nixos"
