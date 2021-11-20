From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools: Make msize larger to silence warning
Date: Sat, 20 Nov 2021 15:44:05 +0000
Message-ID: <142577.c974668830@nixpkgs.nixlore.dev>
In-Reply-To: <142577@nixpkgs.nixlore.dev>
References: <142577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142577#issuecomment-974668830
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [install step (`IS`)](https://github.com/NixOS/nixpkgs/blob/7fad01d9d5a3f82081c00fb57918d64145dc904c/nixos/tests/hibernate.nix#L87), which caused the hydra failure, (sometimes) succeeds with a larger `nodes.machine.virtualisation.memorySize`.
But, contrary to our expectations, the runtime performance of `IS` is significantly decreased compared to using the old `msize` setting.

Here are the results of multiple runs of `tests/hibernate.nix`:

- `nixpkgs-unstable` (which doesn't include this PR):
  - `IS` finishes after 302.41 s
  - `IS` finishes after 332.51 s
- This PR applied on top of `nixpkgs-unstable`, `memorySize = 1024`
  - Failure: While running `nixos-install`, the test hangs with 100% CPU in the python test runner, while the machine idles
  - `IS` finishes after 611.15 s
    with suspicious output `machine # [  189.432660] hrtimer: interrupt took 3697118 ns` while running `nixos-install`.
- This PR applied on top of `nixpkgs-unstable`, `memorySize = 2048`
  - `IS` finishes after 1056.41 s
    Note that this run takes longer while using more memory.


The boot and hibernation performance of machine `hibernate` seems unaffected by the increased `msize`.

I'd suggest to revert this PR.
