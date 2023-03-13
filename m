From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Mon, 13 Mar 2023 04:06:37 +0000
Message-ID: <142301.c1465479942@nixpkgs.nixlore.dev>
In-Reply-To: <142301@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#issuecomment-1465479942
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was tracking down build platform contamination in the runtime closures of my cross-compiled machines, and it turns out that a lot of it is coming from this PR. Adding `cffi` to `propagatedNativeBuildInputs` causes it to become part of the runtime closure of the package (because it is referenced in `nix-support/propagated-native-build-inputs`). This is problematic because build-platform cffi pulls in a bunch of other build platform dependencies, which significantly bloat the system closure.

I previously thought this could be fixed by simply adding a `dev` output to each of the packages in this PR, which would move `nix-support/propagated-native-build-inputs` to the `dev` output. I started to do this in #200779, but I now realize that this is not enough. All downstream Python packages would also need a `dev` output as well to avoid build platform contamination.

As a concrete example, consider the `aiodns` -> `pycares` -> `cffi` dependency chain. `pycares` propagates build platform `cffi`, therefore `pycares.out` references `cffi`. If we add a `dev` output to `pycares`, `pycares.out` no longer references `cffi`, but `pycares.dev` does. `aiodns` propagates `pycares`, therefore `aiodns.out` references both `pycares.out` and `pycares.dev`, therefore build platform `cffi` is still part of the closure. If we split `aiodns`, this pushes the problem up a level, but any package that depends on `aiodns` will still have `cffi` in its closure. If every downstream package was split, this should fix the issue (since only the `out` output gets installed), but this seems infeasible.

On the other hand, does build-platform `cffi` really need to be propagated? I've only experimented with a few packages, but I was still able to build `requests` and `aiohttp` after moving `cffi` from `propagatedNativeBuildInputs` to `nativeBuildInputs` in `brotlicffi` and `pycares`.
