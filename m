From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils-unwrapped: install gcc LTO plugin
Date: Wed, 31 Aug 2022 22:35:43 +0000
Message-ID: <188544.c1233491474@nixpkgs.nixlore.dev>
In-Reply-To: <188544@nixpkgs.nixlore.dev>
References: <188544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188544#issuecomment-1233491474
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We shouldn't have binutills depend on GCC that is backwards bootstrapping. We have have the wrapper or a new derivation instead "mix in" this plugin.

That makes sense.

1. We'll need to patch `binutils` a bit to allow that kind of late injection.
2. We'll need to make a bunch of binaries to apply the override. Binaries are (non-exhaustive): `nm`, `strip`, `ld`, `ranlib`, `objcopy` and probably others that have a chance to load linker plugin to understand LTO bytecode.

To avoid the need of need a bunch of `makeWrapper`'s we can inject the path via presence of a file in `/nix-support/`. Or somehow add a `PATH` of the wrapper as well to the search path.

Currently `binutils` hardcodes plugin search path to be relative to it's `lib` and `bin/../lib` folder: https://sourceware.org/git/?p=binutils-gdb.git;a=blob;f=bfd/plugin.c;h=c69fbd7b568ce49d63aa949d1a866c602a9f68f4;hb=HEAD#l487

```c
static void
build_plugin_list (bfd *abfd)
{
  /* The intent was to search ${libdir}/bfd-plugins for plugins, but
     unfortunately the original implementation wasn't precisely that
     when configuring binutils using --libdir.  Search in the proper
     path first, then the old one for backwards compatibility.  */
  static const char *path[]
     = { LIBDIR "/bfd-plugins", BINDIR "/../lib/bfd-plugins" };
...
```
