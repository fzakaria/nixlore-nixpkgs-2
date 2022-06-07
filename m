From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce a type for options that contain the path to a secret file
Date: Tue, 07 Jun 2022 09:46:11 +0000
Message-ID: <174978.rc891009373@nixpkgs.nixlore.dev>
In-Reply-To: <174978.patch.fa226aa3bbc1@nixpkgs.nixlore.dev>
References: <174978@nixpkgs.nixlore.dev> <174978.patch.fa226aa3bbc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174978#discussion_r891009373
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -395,6 +396,30 @@ rec {
> [...]
> +      type = mkOptionType {
> +        name = "secretFile";
> +        description = "quoted path to a secret file";
> +        # either the return value of makeWorldReadable or a proper string. We
> +        # deliberately refuse paths, because toString x and "${x}" behave
> +        # differently. Some modules might handle paths correctly, others will
> +        # not, and anyway users can either quote the path or use makeWorldReadable.
> +        check = x: ((isCoercibleToString x && (x.canBePublic or false)) || (isString x && !(hasPrefix "/nix/store" x))) && (hasPrefix "/" "${x}");

The only thing that you can guarantee is that you can assert that the secret has already been leaked, but not prevent it from leaking.

My understanding of why this is not possible without a special builtin which does not evaluate its operand, or which provide another evaluation loop which is guaranteed to not push any secret is the following:
[`isString x`](https://nixos.org/manual/nix/stable/expressions/builtins.html#builtins-isString) Return true if `x` **evaluates** to a string, and false otherwise.

The evaluation of a path, is similar to a derivation, and as far as I recall submit derivation directly to the Nix daemon.
