From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] penelope: init at 0.9.2
Date: Thu, 26 Oct 2023 23:09:21 +0000
Message-ID: <240422.rc1373910372@nixpkgs.nixlore.dev>
In-Reply-To: <240422.patch.e930da4b0b13@nixpkgs.nixlore.dev>
References: <240422@nixpkgs.nixlore.dev> <240422.patch.e930da4b0b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240422#discussion_r1373910372
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/penelope/default.nix b/pkgs/development/python-modules/penelope/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    inherit owner repo;
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-KlbB7i009UttTp+/MaF3y9CGUkAGEQQq/W+hQYKk9CY=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/brightio/penelope/pull/17.patch";

The prior url is not reprodicuble, since it may change if you push to the PR branch, invalidating the hash
```suggestion
      name = "add-pyproject.patch";
      url = "https://github.com/brightio/penelope/pull/17/commits/b8e0a9b79393d4ed233c67f87e4302aeb5420b72.patch";
```
