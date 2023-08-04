From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] timeshift: Backport upstream shebang fix
Date: Fri, 04 Aug 2023 12:59:23 +0000
Message-ID: <247093.rc1284390823@nixpkgs.nixlore.dev>
In-Reply-To: <247093.patch.43ea14602b3a@nixpkgs.nixlore.dev>
References: <247093@nixpkgs.nixlore.dev> <247093.patch.43ea14602b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247093#discussion_r1284390823
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/timeshift/unwrapped.nix b/pkgs/applications/backup/timeshift/unwrapped.nix
> @@ -26,6 +27,14 @@ stdenv.mkDerivation rec {
> [...]
>      ./timeshift-launcher.patch
> +
> +    # Use /usr/bin/env bash for shebang
> +    # On nixos-unstable this is fixed via 23.07.1 bump
> +    # https://github.com/linuxmint/timeshift/pull/209
> +    (fetchpatch {
> +      url = "https://github.com/linuxmint/timeshift/commit/bb8b2a2020be8c9919310de22f547b46177ed327.patch";
> +      sha256 = "sha256-DyGMxMiUfmm5FCEQD9L7LLj2LxxNVRt+aTNFl4jrH4Y=";

```suggestion
      hash = "sha256-DyGMxMiUfmm5FCEQD9L7LLj2LxxNVRt+aTNFl4jrH4Y=";
```

Use `hash` instead of `sha256` to allow hash overriding with a different algorithm.
