From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/imaginary: init
Date: Wed, 08 Feb 2023 03:20:47 +0000
Message-ID: <215222.rc1099611614@nixpkgs.nixlore.dev>
In-Reply-To: <215222.patch.efee1b5234eb@nixpkgs.nixlore.dev>
References: <215222@nixpkgs.nixlore.dev> <215222.patch.efee1b5234eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215222#discussion_r1099611614
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/imaginary.nix b/nixos/modules/services/networking/imaginary.nix
> @@ -0,0 +1,100 @@
> [...]
> +          bool
> +          int
> +          (nonEmptyListOf str)
> +          str
> +        ]);
> +
> +        options = {
> +          a = mkOption {

are these option names that good? we'd much prefer giving the descriptive names and amending the description with something like `` Corresponds to the `-a` parameter. ``. this wouldn't stop anyone using the original names, but it'd make module instances more readable.

(note: we're only taking issue with `a` and `p`, but `return-size` is totally good as is)
