From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs: Questions about maintaining CUDA-related packaging
Date: Fri, 17 Mar 2023 14:39:41 +0000
Message-ID: <217780.c1473946129@nixpkgs.nixlore.dev>
In-Reply-To: <217780@nixpkgs.nixlore.dev>
References: <217780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217780#issuecomment-1473946129
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RE: Caching "single build that supports all capabilities" vs "multiple builds that support individual cuda architectures"

Since the actual motivation is that we want our binary cache to be 1) useful (minimize cache-misses), and 2) affordable, we should also:

- [ ] Consider upstreaming common performance-related overlays, so that the default nixpkgs import without overlays hits the same cache:
    - https://github.com/Nix-QChem/NixOS-QChem/blob/master/overlay.nix, especially `blas = ...` and `mpi = ...` bits
    - https://github.com/numtide/nixpkgs-unfree/blob/main/overlay.nix
    - https://github.com/SomeoneSerge/nixpkgs-unfree/blob/develop/nix/overlays.nix


EDIT: Being addressed in https://github.com/NixOS/nixpkgs/pull/224068
