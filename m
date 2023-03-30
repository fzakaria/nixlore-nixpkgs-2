From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't set NIX_LIB*_IN_SELF_RPATH by default
Date: Thu, 30 Mar 2023 12:00:18 +0000
Message-ID: <223861.rc1153153435@nixpkgs.nixlore.dev>
In-Reply-To: <223861.patch.88fd6601d81d@nixpkgs.nixlore.dev>
References: <223861@nixpkgs.nixlore.dev> <223861.patch.88fd6601d81d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223861#discussion_r1153153435
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -115,8 +115,6 @@ let
>      ''
>        export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
>        export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
> -      ${lib.optionalString (system == "x86_64-linux") "NIX_LIB64_IN_SELF_RPATH=1"}
> -      ${lib.optionalString (system == "mipsel-linux") "NIX_LIB32_IN_SELF_RPATH=1"}

I'm afraid it's not that easy and depends on specific ports.

In theory non-multilib targets should just use `lib`. In practice what is a multilib has a moot definition: for example `x86_64-linux-glibc` is always multilib while `x86_64-linux-musl` is (or, should be) never multilib.

You can see remnants of multilib in `gcc` itself:

```
$ gcc -print-multi-os-directory
../lib64
```

Sometimes packages are diligent enough to have `lib -> lib64` symlink (or the other way around). Sometimes they are not.

The question here is: What API do we expect for `nixpkgs` to provide and packages to use for non-multilib? Is it always `lib` or something else (`lib64`)? Today we do both with `lib64` being a canonical path.

This change effectively says `lib64` is not considered anymore as a searchpath.
