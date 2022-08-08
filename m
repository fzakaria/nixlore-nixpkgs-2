From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: detect libc location at runtime
Date: Mon, 08 Aug 2022 14:50:58 +0000
Message-ID: <181431.c1208231782@nixpkgs.nixlore.dev>
In-Reply-To: <181431@nixpkgs.nixlore.dev>
References: <181431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181431#issuecomment-1208231782
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do I understand it correctly you are planning to use `cmake` (and a bucnh of other packages) built against one libc to build a few select packages against another libc? Is it typical on darwin to do such a thing? Or do people usually build the whole world with one SDK?

This is a recent change in nixpkgs. It used to be Intel was built with the 10.12 SDK, and Apple Silicon was built with 11.0 SDK. The recent change is to opt-in per-package into the 11.0 SDK on Intel too.

What that means technically is also something I'm not an expert on. For example, libc / libsystem on darwin is typically injected by the loader (kernel?) at run-time, so I imagine despite linking against different libcs, they use the same at run-time. I imagine frameworks provided by Apple also use the same binary at run-time (sans injection), but maybe there are some exceptions for the ones we have source code of. I'm really speculating here, because I don't know the specifics. 🙂

In practice this PR may not necessarily be darwin specific. It's about about using cmake to build with a different libc (via cc wrapper override), without having to rebuild cmake itself.

> > darwin.apple_sdk_11_0.callPackage ./my-package { }
> 
> What does it do? Does it only substitute `stdenv` (and a few `darwin`-specific packages) just for this package? Or does it apply the same for all it's dependencies? I suspect it's the former and `cmake` is only the first example of the breakage. AFAUY ideally you somehow need it to be propagated to all the packages who care. `glibc/musl` or `libstdc/libc++` (to pick an extreme) do it via `pkgs/pksMusl` or `pkgs/pkgsLLVM` to ensure consistent environment.
> 
> Would something like that work for darwin?

I do feel that a separate `callPackage` has limitations (and layer violations), but I'm not sure who is making those decisions. (Edit: This was rushed. I meant to ask, where this was discussed, and where we should further discuss it.)

The relevant part of that special `callPackage` for this PR is:

```nix
let
  clang = stdenv.cc.override {
    bintools = stdenv.cc.bintools.override { libc = packages.Libsystem; };
    libc = packages.Libsystem;
  };
in
  overrideCC stdenv clang;
```

But yes, it overrides specific packages (beyond stdenv), and all the Apple frameworks. See: [pkgs/os-specific/darwin/apple-sdk-11.0/default.nix](https://github.com/NixOS/nixpkgs/blob/d68ba1d746e668865254f03cc4f629d0d1a15f66/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix#L39-L88)

I don't believe it recurses into dependencies.
