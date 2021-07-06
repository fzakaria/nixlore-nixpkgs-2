From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GHA: add basic eval checks
Date: Tue, 06 Jul 2021 14:30:39 +0000
Message-ID: <129427.rc664609783@nixpkgs.nixlore.dev>
In-Reply-To: <129427.rc664471518@nixpkgs.nixlore.dev>
References: <129427@nixpkgs.nixlore.dev> <129427.rc664471518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129427#discussion_r664609783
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

I just checked the runtime of the checks and so far they are not done after 67 minutes which is a bit on the long side.
