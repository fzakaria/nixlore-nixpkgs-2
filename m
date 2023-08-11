From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Fri, 11 Aug 2023 14:49:55 +0000
Message-ID: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This adds LD_FALLBACK_PATH environment variable support to `glibc`. From the commit message:

```
Subject: [PATCH] Implement support for LD_FALLBACK_PATH envvar and related
 command line options

LD_FALLBACK_PATH has the same semantics as LD_LIBRARY_PATH but unlike
LD_LIBRARY_PATH, instead of having the highest priority, it has the
second-lowest (it gets used just before the default system directories).

Thus, LD_FALLBACK_PATH provides a way to specify fallback library paths.

In other words, LD_FALLBACK_PATH provides a way to override system libraries
without creating a chroot.

Consider the following use cases:

* Sometimes you just want to change a set of system libraries for a set of
  programs without changing the system default. For instance, if you have
  different GPUs requiring different libGL, CUDA, and/or OpenCL
  implementations. (Though, specifically for libGL there are better solutions
  for per-screen routing of OpenGL calls.)

  LD_FALLBACK_PATH is especially useful in a developer setting given that
  maintaining multiple (e.g. for each GPU type) per-project chroot
  environments is pretty hard.

* Running a closed-source program (like Steam and its games) on an unsupported
  distribution (this patch was originally created for SLNOS, a distribution
  based on NixOS): closed-source programs commonly override LD_LIBRARY_PATH to
  replace system libraries with their own bundled versions, but they
  frequently do it the wrong way by simply assigning LD_LIBRARY_PATH to point
  at their own /lib directory instead of prepending that /lib path to the
  current value of LD_LIBRARY_PATH, thus failing to pick up any non-system
  libraries they don't bundle but require specific versions of.

  From the perspective of a closed-source program's vendor, LD_FALLBACK_PATH
  --- being the low-priority option --- can't really be used to consistently
  achieve the same effect to as overriding LD_LIBRARY_PATH, thus making it
  unlikely they would ever touch it. But it can be used by other tools to
  supply needed default libraries to the closed-source program in question.

With LD_FALLBACK_PATH, you can just drop all those libraries you want to
replace your defaults into a directory and put its path into LD_FALLBACK_PATH,
or use Nix or a similar package manager to do that for you.
```

## Why?

Basically, `LD_FALLBACK_PATH` provides a cheap ad-hoc alternative to generating app-specific chroots for making wrappers that want to change default libraries.

I made it as a better alternative to #31263 in https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-373294811, and kept it updated since. If you look through that issue, you'll see that neither the original problem, nor any of the related ones mentioned there are solved, even though most of the issues are closed as stale.

I've been using this thing since Spring 2018 without issues.

# Pings

ping @domenkozar and @Ericson2314 who wanted me to PR this and @timokau who also reported happily using my patch in https://github.com/NixOS/nixpkgs/pull/59595#issuecomment-485072071

---
GitHub: https://github.com/NixOS/nixpkgs/pull/248547
base-commit: 95d4e2b793615e62f6b2103c955fb7fa95c837af
