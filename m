From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Wed, 28 Jun 2023 05:55:56 +0000
Message-ID: <239969.rc1244719985@nixpkgs.nixlore.dev>
In-Reply-To: <239969.patch.1b10073ecc17@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.patch.1b10073ecc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1244719985
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -17,46 +22,156 @@
> [...]
> +  datasets = [
> +    "ascent"
> +    "ecg"
> +    "face"
> +  ];
> +  curl = "${lib.getBin buildPackages.curl}/bin/curl";
> +  # Make sure numpy uses the same blas package
> +  numpy' = numpy.override {

Is there a reason to pass a different blas to scipy than to numpy? I saw https://github.com/NixOS/nixpkgs/pull/230131#discussion_r1189673806 but I think we can override blas on package set level as well.
