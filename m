From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.authcaptureproxy: init at 0.4.2
Date: Sun, 21 Feb 2021 01:01:49 +0000
Message-ID: <113855.rc579731210@nixpkgs.nixlore.dev>
In-Reply-To: <113855.patch.47a260ce890b@nixpkgs.nixlore.dev>
References: <113855@nixpkgs.nixlore.dev> <113855.patch.47a260ce890b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113855#discussion_r579731210
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authcaptureproxy/default.nix b/pkgs/development/python-modules/authcaptureproxy/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  # Lower importlib-metadata requirement and remove entirely Python >= 3.8 since
> +  # it's built-in (and the code will use the built-in version)
> +  #
> +  # TODO: update once we have importlib-metadata >= 3.4.0 in nixpkgs
> +  patchPhase = if pythonAtLeast "3.8" then ''
> +    sed -i '/importlib-metadata/d' pyproject.toml
> +  '' else ''
> +    sed -i 's/importlib-metadata = "^3.4.0"/importlib-metadata = "^1.7.0"/' pyproject.toml

Upgrading importlib-metadata is quite an invasive change, so I decided not to take that on here.
