From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: Pull tools into PATH
Date: Fri, 03 Jun 2022 22:39:11 +0000
Message-ID: <176158.rc889398507@nixpkgs.nixlore.dev>
In-Reply-To: <176158.patch.c1eaa298c7ca@nixpkgs.nixlore.dev>
References: <176158@nixpkgs.nixlore.dev> <176158.patch.c1eaa298c7ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176158#discussion_r889398507
X-GitHub-Login: martinetd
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

upstream has been reactive with your previous PRs, let's wait until this gets merged imo
