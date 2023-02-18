From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] express #208478 as assertions
Date: Sat, 18 Feb 2023 09:11:31 +0000
Message-ID: <210019.rc1110927773@nixpkgs.nixlore.dev>
In-Reply-To: <210019.patch.d7aad245314e@nixpkgs.nixlore.dev>
References: <210019@nixpkgs.nixlore.dev> <210019.patch.d7aad245314e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210019#discussion_r1110927773
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -258,10 +262,14 @@ in
> [...]
> -  (prevStage: stageFun prevStage {
> +  (prevStage:
> +    # previous stage0 stdenv:
> +    assert isFromBootstrapFiles prevStage.binutils.bintools;
> +    assert isFromBootstrapFiles prevStage."${localSystem.libc}";
> +    assert isFromBootstrapFiles prevStage.gcc-unwrapped;
> +    assert isFromBootstrapFiles prevStage.coreutils;
> +    assert isFromBootstrapFiles prevStage.gnugrep;

I think the asserts are useful and look reasonable to be merged as is.

I wonder if something more ergonomic could be added into `stageFun` itself, like a set of attribute names to verify the asserts. The caller change could look like:

before:

```nix
  (prevStage:
    # previous stage0 stdenv:
    assert isFromBootstrapFiles prevStage.binutils.bintools;
    assert isFromBootstrapFiles prevStage."${localSystem.libc}";
    assert isFromBootstrapFiles prevStage.gcc-unwrapped;
    assert isFromBootstrapFiles prevStage.coreutils;
    assert isFromBootstrapFiles prevStage.gnugrep;
stageFun prevStage {
```

After

```nix
(prevStage: stageFun prevStage {
   assertComesFromBootstrapFiles = with prevStage; [
     binutils.bintools
     "${localSystem.libc}"
     gcc-unwrapped
     coreutils
     gnugrep
    ...
  ];
```

Don't know if `assertComesFromBootstrapFiles` is trivially implementable.
