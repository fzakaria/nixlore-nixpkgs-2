From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] stdenv: add buildPlatformCanExecuteHostPlatform
Date: Fri, 10 Mar 2023 04:25:36 +0000
Message-ID: <220435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220435
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc: @Ericson2314 @alyssais @sternenseemann  @trofi for feedback on whether or not this is a good idea.

### Description of changes

This PR adds `stdenv.buildCanExecuteHost`, which is defined as:

```
  buildCanExecuteHost = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
```

### Motivation

By making the above expression referenceable by the nice short string `stdenv.buildCanExecuteHost` (which never needs to be parenthesized), I hope people will find it more convenient to type and therefore be more likely to use it instead of `stdenv.buildPlatform==stdenv.hostPlatform`

I think that `stdenv.buildPlatform==stdenv.hostPlatform` is almost always the wrong thing, and we should start discouraging it.  This PR adds `stdenv.buildCanExecuteHost`, which is almost always what should be used instead.

#### Specific Example

My buildfarm is a bunch of AMD Opterons.  I recently switched over to expressing the `-march=` flag for them the correct way: by creating a new local `hostPlatform` called `opteron` for them which sets `gcc.arch="bdver1"` (and equivalent for `rustc`).  Previously I'd just been kludging it into `NIX_CFLAGS_COMPILE` with an overlay.

I have a few other `x86_64` machines which do not support the `bdver1` instructions (mostly the AVX/SSE stuff).  So these machines will segfault if you try to use an `opteron`-compiled `ffmpeg` on them.  Therefore, I do two builds of nixpkgs for x86_64 in parallel: one for `opteron` and one for `lib.systems.examples.gnu64` (which is the "vanilla" `x86_64`).

Here's the problem:

```
  stdenv.buildPlatform != stdenv.hostPlatform
```

because

```
  opteron != lib.systems.examples.gnu64
```

... but this scenario really is not a cross-compile, except maybe from the perspective the `stdenv` bootstrap.  Most packages that are doing an equality-test between `buildPlatform` and `hostPlatform` really just want to know if the build platform can execute host binaries -- usually because upstream's build machinery is broken in that case so features have to be disabled.

Unfortunately we've established `stdenv.buildPlatform==stdenv.hostPlatform` as the idiom for "is this a cross compile?".  So I'd like to make it *more* convenient for package authors to use `stdenv.buildPlatform.canExecute stdenv.hostPlatform`, by making it less verbose for them to type.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220435
base-commit: c7a94612a7a5b26dba69cdb87381ef9359d11d93
