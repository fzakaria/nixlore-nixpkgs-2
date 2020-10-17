From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysam: add libdeflate and enable tests
Date: Sat, 17 Oct 2020 19:37:45 +0000
Message-ID: <100823.rc506976643@nixpkgs.nixlore.dev>
In-Reply-To: <100823.rc506954086@nixpkgs.nixlore.dev>
References: <100823@nixpkgs.nixlore.dev> <100823.rc506954086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100823#discussion_r506976643
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysam/default.nix b/pkgs/development/python-modules/pysam/default.nix
> @@ -27,17 +28,49 @@ buildPythonPackage rec {
> [...]
>    checkInputs = [ pytest bcftools htslib ];
> -  checkPhase = "py.test";
> 
> -  # tests require samtools<=1.9
> -  doCheck = false;
> -  preCheck = ''
> +  # # tests require samtools<=1.9
> +  # doCheck = false;

To be precise, `samtools <= 1.9` still applies, but we are skipping the failing tests which are known issues upstream, due to be fixed in a future release.
