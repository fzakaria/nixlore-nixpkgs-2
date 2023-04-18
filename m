From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.slug: init at 1.0.1
Date: Tue, 18 Apr 2023 06:24:55 +0000
Message-ID: <226669.rc1169548858@nixpkgs.nixlore.dev>
In-Reply-To: <226669.patch.114ea420db12@nixpkgs.nixlore.dev>
References: <226669@nixpkgs.nixlore.dev> <226669.patch.114ea420db12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226669#discussion_r1169548858
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/slug/default.nix b/pkgs/development/ocaml-modules/slug/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "ocaml-slug";
> +    rev = version;
> +    sha256 = "sha256-pIk/0asSyibXbwmBSBuLwl2SS9aw6dNDDvwO+1VJGf8=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    re
> +    uutf

I don't think this is particularly important, but it looks like `uutf` is not needed to be in `propagatedBuildInputs`.

`requires = "re uunf.string uuseg.string"`

I get this by building the package and then running `cat ./result/lib/ocaml/4.14.1/site-lib/slug/META`.
