From: "jperras" <jperras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pycritty: init at 0.3.5
Date: Sat, 26 Jun 2021 18:42:04 +0000
Message-ID: <128166.rc659210454@nixpkgs.nixlore.dev>
In-Reply-To: <128166.rc659186494@nixpkgs.nixlore.dev>
References: <128166@nixpkgs.nixlore.dev> <128166.rc659186494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128166#discussion_r659210454
X-GitHub-Login: jperras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycritty/default.nix b/pkgs/development/python-modules/pycritty/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  propagatedBuildInputs = [ pyyaml ];
> +
> +  postPatch = ''
> +    # remove custom install
> +    substituteInPlace setup.py \
> +      --replace "'install': PostInstallHook," ""
> +  '';

@SuperSandro2000 If the custom `cmdclass` for this particular package is permitted to run, it attempts to create directories in your `$HOME` dir; that's the reason I disabled it. The package does not *need* these to run, and in fact fails to build on nix due to `$HOME` being set to the read-only `/homeless-shelter`.

What would be the most acceptable solution, here?
