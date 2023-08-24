From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyxlsb: init at 1.0.10
Date: Thu, 24 Aug 2023 01:27:22 +0000
Message-ID: <247906.rc1303689441@nixpkgs.nixlore.dev>
In-Reply-To: <247906.patch.2be777b47fa5@nixpkgs.nixlore.dev>
References: <247906@nixpkgs.nixlore.dev> <247906.patch.2be777b47fa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247906#discussion_r1303689441
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxlsb/default.nix b/pkgs/development/python-modules/pyxlsb/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "pyxlsb";
> +  version = "1.0.10";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-gGLR6oYm0/GYDosc/pGkSDdHRJJC7LYQE7wt+FQ19oU=";

Since the RHS is already an SRI hash (in the format `hashType-hash`), would you mind changing the LHS from `sha256` to `hash`? For transparency, this is not a must-do, as attempts to standardize on SRI hashes everywhere have failed in the past, but I feel like there is a popular preference to use `hash` on the LHS when the RHS _is_ an SRI hash.
