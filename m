From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbugs: init at 3.2.3
Date: Tue, 23 May 2023 12:57:28 +0000
Message-ID: <233506.rc1202282753@nixpkgs.nixlore.dev>
In-Reply-To: <233506.patch.cfbff1faffc9@nixpkgs.nixlore.dev>
References: <233506@nixpkgs.nixlore.dev> <233506.patch.cfbff1faffc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233506#discussion_r1202282753
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/openbugs/default.nix b/pkgs/applications/science/machine-learning/openbugs/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "3.2.3";
> +
> +  src = fetchurl {
> +    url = "https://www.mrc-bsu.cam.ac.uk/wp-content/uploads/2018/04/OpenBUGS-${version}.tar.gz";
> +    sha256 = "sha256-oonE2gxKw3H4ATImyF69Cp4d7F3puFiVDkhUy4FLTtg=";
> +  };
> +
> +  nativeBuildInputs = [ glibc_multi gcc_multi libgccjit ];

Including just `gcc_multi` seems to work here. The others are pulled in as part of `gcc_multi`. I assume this is needed because of the `.so` file included in the source package ,right?
