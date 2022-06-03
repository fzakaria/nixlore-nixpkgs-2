From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: Pull tools into PATH
Date: Fri, 03 Jun 2022 23:14:16 +0000
Message-ID: <176158.rc889407923@nixpkgs.nixlore.dev>
In-Reply-To: <176158.rc889398507@nixpkgs.nixlore.dev>
References: <176158@nixpkgs.nixlore.dev> <176158.rc889398507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176158#discussion_r889407923
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bpftrace/default.nix b/pkgs/os-specific/linux/bpftrace/default.nix
> @@ -36,10 +36,25 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/iovisor/bpftrace/commit/77e524e6d276216ed6a6e1984cf204418db07c78.patch";
> +      sha256 = "sha256-p0+GaJvZb0aHzd/Q+xRnwO3i43gTAs1IzDbea3ZuAAk=";
> +    })
> +
> +    # "tools: Allow skipping examples"
> +    (fetchpatch {
> +      url = "https://github.com/iovisor/bpftrace/pull/2256.patch";

What's the gain?

Given the introduced option stays the same and nothing else gets committed to `doc/CMakeLists.txt` before my PR is merged, fetching `.../pull/2256.pach` would make no difference to `.../commit/<id>.patch` wrt. `sha256`, I believe.
