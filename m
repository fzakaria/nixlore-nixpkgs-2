From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymoo: init at 0.6.0
Date: Sat, 06 Aug 2022 03:10:24 +0000
Message-ID: <183018.rc939473058@nixpkgs.nixlore.dev>
In-Reply-To: <183018.patch.83cbb37725d1@nixpkgs.nixlore.dev>
References: <183018@nixpkgs.nixlore.dev> <183018.patch.83cbb37725d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183018#discussion_r939473058
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymoo/default.nix b/pkgs/development/python-modules/pymoo/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    sha256 = "sha256-uS/gRHI8JrXspkms2hlIQNtMiF6N/pMkVmtBzZTMJ2Q=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "cma==2.7" "cma"
> +    sed -i pymoo/experimental/constr.py \
> +      -e '1ifrom pymoo.core.replacement import ReplacementSurvival'

not a blocker for this PR, but I feel like this should be upstreamed
