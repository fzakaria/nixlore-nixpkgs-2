From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gensio: 2.1.7 -> 2.2.1, ser2net: 4.2.1 -> 4.3.0
Date: Fri, 08 Jan 2021 21:50:07 +0000
Message-ID: <108808.rc554209604@nixpkgs.nixlore.dev>
In-Reply-To: <108808.rc554204490@nixpkgs.nixlore.dev>
References: <108808@nixpkgs.nixlore.dev> <108808.rc554204490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108808#discussion_r554209604
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gensio/default.nix b/pkgs/development/libraries/gensio/default.nix
> @@ -1,21 +1,41 @@
> [...]
> +      url = "https://github.com/cminyard/gensio/commit/12f6203e6f7aa42172177d7b0870777b605af8d9.patch";
> +      sha256 = "19dr4iacccc4il3asdxkag6cj2yc4bxd8p451syfxdm6289rwxic";
> +    })
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = pname;

Yes, but `nix-update` is not contained within nixpkgs and the manual references this as a valid update script choice [here](https://nixos.org/manual/nixpkgs/unstable/#ssec-stdenv-attributes).

Edit: Looking further into this, this conveniently wraps `nix-update` to allow things like `nix-shell maintainers/scripts/update.nix --argstr maintainer emantor` which will automatically update all packages I maintain. AFAICS this functionality is not available with nix-update as a standalone.
