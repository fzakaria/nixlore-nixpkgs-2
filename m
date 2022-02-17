From: "renatoGarcia" <renatoGarcia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snakemake: 6.10.0 -> 6.15.5
Date: Thu, 17 Feb 2022 14:45:29 +0000
Message-ID: <159026.rc809126892@nixpkgs.nixlore.dev>
In-Reply-To: <159026.patch.358ba4ca56e7@nixpkgs.nixlore.dev>
References: <159026@nixpkgs.nixlore.dev> <159026.patch.358ba4ca56e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159026#discussion_r809126892
X-GitHub-Login: renatoGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/snakemake/default.nix b/pkgs/applications/science/misc/snakemake/default.nix
> @@ -29,12 +29,30 @@ python3Packages.buildPythonApplication rec {
> [...]
> -  src = python3Packages.fetchPypi {
> -    inherit pname version;
> -    sha256 = "199a86c8d1fcfdb88c4271a1507b0ab371a15bc407f2dad9b0ab8c43438adff8";
> +  src = fetchFromGitHub {
> +    owner = "snakemake";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-jxHMvA73Y2+BizlIrz30T5JVCnA5sROqt4p1+dm0bNM=";

I'm getting a hash mismatch here. Works with:
    sha256 = "0rd11fz4naav0q2mnq795gaqhhkxzsdc4wbz6jqk8lzkya0bph4b";
