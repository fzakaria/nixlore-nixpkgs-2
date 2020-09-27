From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.entrypoint2: init at 0.2.1
Date: Sun, 27 Sep 2020 01:51:38 +0000
Message-ID: <98895.rc495515309@nixpkgs.nixlore.dev>
In-Reply-To: <98895.rc495512124@nixpkgs.nixlore.dev>
References: <98895@nixpkgs.nixlore.dev> <98895.rc495512124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98895#discussion_r495515309
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/entrypoint2/default.nix b/pkgs/development/python-modules/entrypoint2/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    substituteInPlace setup.py --replace "argparse" ""
> +  '';
> +
> +  checkInputs = [ EasyProcess pathpy pytest ];
> +
> +  checkPhase = ''
> +    # 0.2.1 has incompatible pycache files included, but this is fixed in master
> +    rm -rf tests/__pycache__

Done, included in comment.
