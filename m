From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snakemake: 6.0.5 -> 6.5.0
Date: Wed, 23 Jun 2021 11:20:18 +0000
Message-ID: <127829.rc656999194@nixpkgs.nixlore.dev>
In-Reply-To: <127829.r690521641@nixpkgs.nixlore.dev>
References: <127829@nixpkgs.nixlore.dev> <127829.r690521641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127829#discussion_r656999194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/connection_pool/default.nix b/pkgs/development/python-modules/connection_pool/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "connection_pool";
> +  version = "0.0.3";
> +  disabled = !isPy3k;
> +
> +  # tests are missing from the PyPi tarball
> +  src = fetchPypi {
> +    inherit pname version;

```suggestion
  pname = "connection-pool";
  version = "0.0.3";

  # tests are missing from the PyPi tarball
  src = fetchPypi {
    pname = "connection_pool";
    inherit pname version;
```
