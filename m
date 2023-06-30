From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Fri, 30 Jun 2023 21:50:27 +0000
Message-ID: <240433.rc1248306918@nixpkgs.nixlore.dev>
In-Reply-To: <240433.rc1248151449@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.rc1248151449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1248306918
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -314,495 +368,1016 @@ rec {
> [...]
> +  #  - sigtool is too old and does not accept the `--sign` argument;
> +  #  - sigtool is new enough to accept the `--sign` argument, but it aborts when it is invoked on a
> +  #    binary that is already signed; or
> +  #  - compiler-rt attempts to invoke `codesign` on x86_64-darwin, but `sigtool` is not currently
> +  #    part of the x86_64-darwin bootstrap tools.
> +  #
> +  # This stage also builds CF and Libsystem to simplify assertions and assumptions for later by
> +  # making sure both packages are present on x86_64-darwin and aarch64-darwin.

One of the goals of the rework is to be decoupled from what’s in the bootstrap, so I’d say no. Even if the bootstrap tools are updated with the latest versions, it seems like it would be better to stay decoupled to allow future updates to be made independently of what’s in the bootstrap tools.

Regarding rebuilds, if something is not specified in the overlay, it will be rebuilt (as needed due to lazy evaluation).
