From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Wed, 02 Aug 2023 13:54:05 +0000
Message-ID: <245509.rc1281942849@nixpkgs.nixlore.dev>
In-Reply-To: <245509.r1559058904@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev> <245509.r1559058904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#discussion_r1281942849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colour/default.nix b/pkgs/development/python-modules/colour/default.nix
> @@ -1,15 +1,39 @@
> [...]
> +  nativeCheckInputs = [
> +    nose3
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    nosetests -sx .

Running the tests with pytest does not just work?
