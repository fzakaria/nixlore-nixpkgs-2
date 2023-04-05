From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.schemdraw: init at 0.16, add dependencies
Date: Wed, 05 Apr 2023 23:13:46 +0000
Message-ID: <222012.rc1159114191@nixpkgs.nixlore.dev>
In-Reply-To: <222012.patch.4da5ab286d0b@nixpkgs.nixlore.dev>
References: <222012@nixpkgs.nixlore.dev> <222012.patch.4da5ab286d0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222012#discussion_r1159114191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/schemdraw/default.nix b/pkgs/development/python-modules/schemdraw/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  # Strip out references to unfree fonts from the test suite
> +  postPatch = ''
> +    substituteInPlace test/test_styles.ipynb --replace "font='Times', " ""
> +  '';
> +
> +  checkPhase = ''
> +    sh ./runtest.sh

Please do not use peoples wrappers scripts. We want to execute pytest through our hook
