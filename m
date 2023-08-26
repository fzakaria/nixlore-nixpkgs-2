From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add fortify flags after invocation args, not before
Date: Sat, 26 Aug 2023 23:18:06 +0000
Message-ID: <246244.c1694520569@nixpkgs.nixlore.dev>
In-Reply-To: <246244@nixpkgs.nixlore.dev>
References: <246244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246244#issuecomment-1694520569
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh good.

My vague theory with the `moz_xcalloc` errors is that it's not a clang vs. fortify-headers thing, instead it's just that mozilla are themselves doing some screwy (and potentially brittle) stuff with `#include_next` (see the`system_wrappers` and `stl_wrappers`), and the fortify-headers unexpectedly importing `stdlib.h` in `wchar.h:26` breaks things.

This makes me wish there were a nice way to **omit** the fortify headers on a package-by-package basis. Ideally they would omit themselves if `_FORTIFY_SOURCE` is 0 or undefined, but that's not how things currently work.
