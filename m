From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-misc: init at 0.1.4
Date: Mon, 13 Sep 2021 00:25:46 +0000
Message-ID: <137464.rc706937167@nixpkgs.nixlore.dev>
In-Reply-To: <137464.rc706922242@nixpkgs.nixlore.dev>
References: <137464@nixpkgs.nixlore.dev> <137464.rc706922242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137464#discussion_r706937167
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-misc/default.nix b/pkgs/development/python-modules/scikit-misc/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = [ cython gfortran numpy ];
> +
> +  # Testing packages that involve cython is a little tricky. We need to point
> +  # pytest to the output directory instead of the source directory. See
> +  #   * https://github.com/NixOS/nixpkgs/pull/137038
> +  #   * https://discourse.nixos.org/t/cant-import-cythonized-modules-at-checkphase/14207
> +  # for more information.
> +  checkInputs = [ pytest-cov pytestCheckHook ];

Done in https://github.com/NixOS/nixpkgs/pull/137464/commits/2a9a4a57c5b5a090bc72809d1db482c227498e31.
