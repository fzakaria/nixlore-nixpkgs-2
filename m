From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: mark compatible with 5.12 kernel
Date: Fri, 30 Apr 2021 12:01:29 +0000
Message-ID: <121113.c830045528@nixpkgs.nixlore.dev>
In-Reply-To: <121113@nixpkgs.nixlore.dev>
References: <121113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121113#issuecomment-830045528
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is probably a test somewhere that uses the latest kernel together with zfs to test something and that would fail with an updated kernel.

Ding ding ding

https://github.com/NixOS/nixpkgs/blob/7fff32f51b56b2531b9cae528f867fdd3982a048/nixos/tests/zfs.nix#L11

I'm not sure whether this is blocking though (if it is, it definitely shouldn't be though IMO) and I don't think our test would discover the minor incompatibilities that still exist (even stable has a few 5.12 compat patches already, those probably cover basic functionality).

***

The question we should be asking ourselves here is whether we want to say: "We know it's broken but it might work for you anyways" or "We think it works but it might still be broken for you."

I personally think setting the *unstable* ZFS package as compatible before an official ZFS META bump would be fine (users who use it should not expect stability) but only if it actually included compat patches for which you can be fairly certain that they should cover most of the incompat. (i.e. an unreleased master that *should* be compatible but isn't yet released).

Otherwise, users should just use `allowBroken` as @hmenke said.
