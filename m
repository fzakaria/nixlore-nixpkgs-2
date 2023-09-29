From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Init: coqPackages.vcfloat at v2.1.1
Date: Fri, 29 Sep 2023 08:03:21 +0000
Message-ID: <257959.rc1341044511@nixpkgs.nixlore.dev>
In-Reply-To: <257959.patch.bca5908585b1@nixpkgs.nixlore.dev>
References: <257959@nixpkgs.nixlore.dev> <257959.patch.bca5908585b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257959#discussion_r1341044511
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/vcfloat/default.nix b/pkgs/development/coq-modules/vcfloat/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  releaseRev = v: "v${v}";
> +  propagatedBuildInputs = [ interval compcert flocq bignums ];
> +  meta = {
> +    description =
> +      "VCFloat is a tool for Coq proofs about floating-point round-off error.";
> +    maintainers = with maintainers; [ quinn-dougherty ];
> +  };
> +}

Is this auto-formatted with some kind of auto-formatter? I would prefer if you could follow a closer formatting style to what is currently done for Coq packages (see e.g., the example from the [documentation](https://nixos.org/manual/nixpkgs/unstable/#sec-language-coq)). In particular, make the `defaultVersion` more compact, add empty lines to give some space (that makes reading easier), do not add newlines between `=` and strings (release hash and description).

This is also missing a `license` field.
