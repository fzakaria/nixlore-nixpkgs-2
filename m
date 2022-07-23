From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/k3s: add multi-node test, test basic flannel networking
Date: Sat, 23 Jul 2022 18:06:35 +0000
Message-ID: <182445.c1193165557@nixpkgs.nixlore.dev>
In-Reply-To: <182445@nixpkgs.nixlore.dev>
References: <182445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182445#issuecomment-1193165557
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me:

> ```
> $ nix-build -A k3s.passthru.tests.single-node
> $ nix-build -A k3s.passthru.tests.multi-node
> ```

Does **not** work for me:

> ```
> $ nix build .#k3s.passthru.tests.single-node
> $ nix build .#k3s.passthru.tests.multi-node
> ```

At "nixos/tests/k3s/default.nix", by replacing `import` with `handleTest` I was able to build the test. So it is not a matter of how I'm triggering the test, but of how the code is not being executed equally by our different testing method. My expectation is that it should work both ways.

I've noticed that another package with many tests (./installed-tests) use a `pkgs.newScope` technique and `pkgs.recurseIntoAttrs`. I don't know which method is more correct. We could, to keep things simple, add two lines to `all-tests.nix` and keep k3s files inside `k3s` folder. Until we can better figure out this.
