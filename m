From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GHA: add basic eval checks
Date: Mon, 27 Sep 2021 20:05:12 +0000
Message-ID: <129427.rc717006211@nixpkgs.nixlore.dev>
In-Reply-To: <129427.patch.7904fffeefcd@nixpkgs.nixlore.dev>
References: <129427@nixpkgs.nixlore.dev> <129427.patch.7904fffeefcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129427#discussion_r717006211
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/nixpkgs-basic-release-checks.nix b/pkgs/top-level/nixpkgs-basic-release-checks.nix
> @@ -0,0 +1,53 @@
> [...]
> +    export NIX_PATH=nixpkgs=$TMPDIR/barf.nix
> +    opts=(--option build-users-group "")
> +    nix-store --init
> +
> +    echo 'abort "Illegal use of <nixpkgs> in Nixpkgs."' > $TMPDIR/barf.nix
> +
> +    # Make sure that Nixpkgs does not use <nixpkgs>.
> +    badFiles=$(find $src/pkgs -type f -name '*.nix' -print | xargs grep -l '^[^#]*<nixpkgs\/' || true)

Is this expected that this `grep`s through nix files, while hitting comments?
