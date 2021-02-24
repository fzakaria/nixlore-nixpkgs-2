From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Wed, 24 Feb 2021 08:04:10 +0000
Message-ID: <105026.c784878495@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-784878495
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a quick look at [the latest evaluation](https://hydra.nixos.org/eval/1651247) (still many jobs queued at the moment):

* `openbsm` and others (at least https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-781855264) still block a lot of things (including Go) — the biggest issue
* `parso` has a flaky test, exposed by coarse timings on macOS: https://github.com/davidhalter/parso/pull/177
* `sqlalchemy` has one broken test on the latest Python: https://github.com/NixOS/nixpkgs/pull/114158
* `perl5.32.1-Crypt-OpenSSL-Random` broke for some reason: https://hydra.nixos.org/build/137486622/nixlog/1
* `libXrandr` crashed due to illegal instruction (I can't reproduce): https://hydra.nixos.org/build/137493175/nixlog/1

It feels like we're getting really close.
