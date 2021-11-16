From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.weasyprint: 52 -> 53.4
Date: Tue, 16 Nov 2021 23:31:07 +0000
Message-ID: <146315.rc750767732@nixpkgs.nixlore.dev>
In-Reply-To: <146315.patch.e9511873045e@nixpkgs.nixlore.dev>
References: <146315@nixpkgs.nixlore.dev> <146315.patch.e9511873045e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146315#discussion_r750767732
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydyf/default.nix b/pkgs/development/python-modules/pydyf/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "pydyf";
> +  version = "0.1.2";
> +  disabled = !isPy3k;
> +
> +  # setup.py is auto-generated and doesn't pass the flake8 check
> +  checkPhase = ''
> +    runHook preCheck
> +    pytest --ignore=setup.py

This could probably use `pytestCheckHook`: https://nixos.org/manual/nixpkgs/stable/#using-pytestcheckhook
