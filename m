From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libliftoff Project version: 0.5.0-dev
Date: Tue, 07 Mar 2023 09:25:16 +0000
Message-ID: <219571.c1457832269@nixpkgs.nixlore.dev>
In-Reply-To: <219571@nixpkgs.nixlore.dev>
References: <219571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219571#issuecomment-1457832269
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Costabo1 thank you for providing configuration.

With this I was able to reproduce the issue.

There are actually 2 issues libliftoff and wlroots don't build on `aarch64-linux` due to C compiler warnings being treated as errors
specifically       "-W-error=sign-conversion" for libliftoff and       "-W-error=maybe-uninitialized" for wlroots

simplest way to reproduce the error is to run on you raberrypi4 
```
nix build github:hyprwm/Hyprland
```

You can/should report this to Hyprland as they seem to support `aarch64-linux` and you can also report this upstream to libliftoff and wlroots, eg for libliftoff similar issue were fixed very recently in https://gitlab.freedesktop.org/emersion/libliftoff/-/commit/25dd6d662e6ee2ef756d3e6d6cf836dad9bdad85

meanwhile as a work around I was able to build Hyperland or aarch64-linux but disabling compile warnings
by adding

```
    env.NIX_CFLAGS_COMPILE = toString [
      "-Wno-error=sign-conversion"
    ];

```
to libliftoff derivation

and
```
    env.NIX_CFLAGS_COMPILE = toString [
       "-Wno-error=maybe-uninitialized"
    ];

```
to wlroots


hopefully this helps,

as for this issue, its not related to nixpkgs
