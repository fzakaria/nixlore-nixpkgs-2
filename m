From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: entangle
Date: Wed, 22 Mar 2023 10:58:04 +0000
Message-ID: <221918.c1479350623@nixpkgs.nixlore.dev>
In-Reply-To: <221918@nixpkgs.nixlore.dev>
References: <221918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221918#issuecomment-1479350623
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by libdeflate moving toward CMake build and providing `.pc` output, and `pkg-config` expecting `libdeflate` alongside `libtiff`. It therefore should be fixed at the `libtiff` side by propagating `libdeflate` using the `propagateBuildInputs`.

As fixes on the `libtiff` build triggers mass rebuilds, I put the PR on the `staging` branch, and it would take a while (a month maybe) to go into nixos-unstable after being merged. Before that, you can workaround this issue by using
```nix
entangle.overrideAttrs (prevAttrs: { buildInputs = prevAttrs.buildInputs ++ [ libdeflate ]; })
```
as `entangle`.

Here is a nice PR tracker:
https://nixpk.gs/pr-tracker.html?pr=222518
