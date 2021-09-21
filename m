From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cliphist: init at 0.1.0
Date: Tue, 21 Sep 2021 12:33:01 +0000
Message-ID: <138752.rc712992365@nixpkgs.nixlore.dev>
In-Reply-To: <138752.rc712680487@nixpkgs.nixlore.dev>
References: <138752@nixpkgs.nixlore.dev> <138752.rc712680487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138752#discussion_r712992365
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/cliphist/default.nix b/pkgs/tools/wayland/cliphist/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sentriz";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-CZW7dhOd7E74VNjnvhxvSSUZQtbkGi4uRUM9YQCuJZw=";
> +  };
> +
> +  vendorSha256 = "sha256-rxE4fNS3THWAfqIpKLPQ+a9dl1fDnIlMfvblb7JqfBc=";

Derivations that are passed hashes are so called [fixed-output derivations](https://nixos.org/manual/nix/stable/#fixed-output-drvs). If you pass it a hash of a derivation you already have in your store¹, it will be used instead of getting the new one, ignoring that the URL changed.

You can double-check by changing the first letter of the hash to `0` or `1`, which will hopefully not exist in your store and force Nix to re-download it and tell you the correct hash.

---

1. Their names also have to match, which is rarer with Go modules where it depends on `name` (`${name}-go-modules`) but can happen.
