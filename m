From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GHA: add basic eval checks
Date: Tue, 06 Jul 2021 11:36:40 +0000
Message-ID: <129427.rc664475300@nixpkgs.nixlore.dev>
In-Reply-To: <129427.rc664471518@nixpkgs.nixlore.dev>
References: <129427@nixpkgs.nixlore.dev> <129427.rc664471518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129427#discussion_r664475300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/tarball.yml b/.github/workflows/tarball.yml
> @@ -0,0 +1,15 @@
> [...]
> +
> +jobs:
> +  tests:
> +    runs-on: ubuntu-latest
> +    steps:
> +    - uses: actions/checkout@v2
> +    - uses: cachix/install-nix-action@v13
> +    - run: nix-build pkgs/top-level/release.nix -A tarball --arg supportedSystems '[ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ]'

OOMs with all anyway:
https://github.com/NixOS/nixpkgs/pull/129427/checks?check_run_id=2998217938 https://github.com/NixOS/nixpkgs/pull/129427/checks?check_run_id=2998218312
