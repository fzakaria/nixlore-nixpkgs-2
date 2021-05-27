From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uproot: init at 4.0.8
Date: Thu, 27 May 2021 06:58:26 +0000
Message-ID: <124557.rc640339129@nixpkgs.nixlore.dev>
In-Reply-To: <124557.patch.9d84a8463953@nixpkgs.nixlore.dev>
References: <124557@nixpkgs.nixlore.dev> <124557.patch.9d84a8463953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124557#discussion_r640339129
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-hep-testdata/default.nix b/pkgs/development/python-modules/scikit-hep-testdata/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  doCheck = false; # tests require networking
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +  preCheck = ''
> +    export HOME="$(mktemp -d)"
> +  '';

If we don't run the tests then this could be removed and replace with a `pythonImportsCheck`.
