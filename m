From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Thu, 21 Sep 2023 06:18:50 +0000
Message-ID: <254813.rc1332526039@nixpkgs.nixlore.dev>
In-Reply-To: <254813.rc1332383435@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.rc1332383435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1332526039
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rosenpass/default.nix b/nixos/tests/rosenpass/default.nix
> @@ -0,0 +1,193 @@
> [...]
> +
> +            # Rosenpass requires keys in binary format.
> +            # However, we want to avoid storing binary files in the nixpkgs repository.
> +            # We are providing keys in base64 encoded format
> +            # in `/etc/rosenpass/**/*pq{p,s}k` via `environment.etc`.
> +            # This service decodes those files back into the binary format that
> +            # Rosenpass expects.
> +            # See also `etcPath x y` and `etcPathBin x y`.

Yes, but it would be slightly more involved. The public parts would have to be shared between the two VMs at runtime.
