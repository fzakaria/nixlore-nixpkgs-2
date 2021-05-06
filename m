From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.logica: init at 1.3.13
Date: Thu, 06 May 2021 08:18:52 +0000
Message-ID: <121469.rc627185322@nixpkgs.nixlore.dev>
In-Reply-To: <121469.patch.af3ae7eff5cc@nixpkgs.nixlore.dev>
References: <121469@nixpkgs.nixlore.dev> <121469.patch.af3ae7eff5cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121469#discussion_r627185322
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/logica/default.nix b/pkgs/applications/science/logic/logica/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  checkPhase = ''
> +    ${python.interpreter} logica/run_all_tests.py
> +  '';
> +
> +  # PyPI tarball doesn't ship all the tests files, and upstream repository does
> +  # not have a setup.py

They must somehow create that `setup.py`. So we should be able to use `fetchFromGitHub` and do create it in `preBuild`.
