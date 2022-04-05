From: "willjr" <willjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add TrueType font for Lao language
Date: Tue, 05 Apr 2022 01:18:52 +0000
Message-ID: <167132.rc842257091@nixpkgs.nixlore.dev>
In-Reply-To: <167132.patch.0fac08c0b5ab@nixpkgs.nixlore.dev>
References: <167132@nixpkgs.nixlore.dev> <167132.patch.0fac08c0b5ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167132#discussion_r842257091
X-GitHub-Login: willjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/lao/default.nix b/pkgs/data/fonts/lao/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "lao";
> +  version = "0.0.20060226-10";
> +
> +  src = fetchurl {
> +    url = "mirror://debian/pool/main/f/fonts-lao/fonts-lao_0.0.20060226.orig.tar.xz";
> +    sha256 = "sha256-DlgdyfhxxzVkNIL+NGsQ+PRlNkCuG3v2OahkIEYx60o=";
> +  };

(non-blocking)

```suggestion
  src = let
    version-prefix-match = builtins.match "([^-]+).*" version;
    version-prefix = builtins.elemAt version-prefix-match 0;
  in fetchurl {
    url = "mirror://debian/pool/main/f/fonts-lao/fonts-lao_${version-prefix}.orig.tar.xz";
    sha256 = "sha256-DlgdyfhxxzVkNIL+NGsQ+PRlNkCuG3v2OahkIEYx60o=";
  };
```
