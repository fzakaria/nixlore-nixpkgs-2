From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flake: add Nixpkgs default arguments as input
Date: Tue, 23 Jan 2024 01:33:11 +0000
Message-ID: <160061.c1905131978@nixpkgs.nixlore.dev>
In-Reply-To: <160061@nixpkgs.nixlore.dev>
References: <160061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160061#issuecomment-1905131978
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe a compromise would be to create a proxy flake repo under `nix-community` akin to `nixpkgs-unfree`, which would import `nixpkgs` with an overridable `config`. On one hand, this would read as less of an endorsement, on the other it'd further discourage users from treating flake inputs as paths (incl. `callPackage "${nixpkgs}/pkgs/...`).

I think @roberth's proposal is very important. The "flakes as paths" pattern is already being commonly abused. E.g., at the time of writing, `github:ggerganov/llama.cpp` imports Nixpkgs almost a dozen times with different configs to expose attributes for different CUDA and ROCm targets, because there isn't a flake-friendly alternative.

I also think it's a fair remark that since it isn't exactly trivial to treat `flake.nix` as a normal Nix function, flakes "as used in practice" are more than a way to pin dependencies. Flakes may not be optimal as a DI system, and that may be a reason not to promote them as such. However, if we're choosing between configs as flake inputs and flake inputs as paths, and there's still no prospect of a third option, I think we should choose the former.

@edolstra I wonder how you feel on the matter now that some time has passed?

---

Regarding the implementation and mirroring some comments from the nixos matrix: since flakes weren't designed to be a DI system, they aren't particularly strong in this role. E.g. if one wanted to use `nixpkgs` and `flake-parts`, and tried additionally to minimize the flake graph, they'd likely have a trouble making `flake-parts`' [`nixpkgs-lib`](https://github.com/hercules-ci/flake-parts/blob/07f6395285469419cf9d078f59b5b49993198c00/flake.nix#L5) use the same revision of `nixpkgs` as the parent flake.
