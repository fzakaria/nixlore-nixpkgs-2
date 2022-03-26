From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cryptography-vectors: normalise attr name
Date: Sat, 26 Mar 2022 14:14:26 +0000
Message-ID: <165380.rc835769582@nixpkgs.nixlore.dev>
In-Reply-To: <165380.rc833640581@nixpkgs.nixlore.dev>
References: <165380@nixpkgs.nixlore.dev> <165380.rc833640581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165380#discussion_r835769582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/vectors.nix b/pkgs/development/python-modules/cryptography/vectors.nix
> @@ -1,12 +1,13 @@
> [...]
> +  pname = "cryptography-vectors";
> +  # The test vectors must have the same version as the cryptography package
>    version = cryptography.version;
>  
> -  src = fetchPypi {
> -    inherit pname version;
> +  src = fetchPypi rec {
> +    pname = "cryptography_vectors";

Yes, the download links use `_` (see https://pypi.org/project/cryptography-vectors/#files) which makes no sense.
