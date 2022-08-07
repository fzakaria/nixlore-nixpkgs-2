From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.univers: init at 30.7.0
Date: Sun, 07 Aug 2022 21:26:56 +0000
Message-ID: <182562.rc939724396@nixpkgs.nixlore.dev>
In-Reply-To: <182562.patch.6f67f8505181@nixpkgs.nixlore.dev>
References: <182562@nixpkgs.nixlore.dev> <182562.patch.6f67f8505181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182562#discussion_r939724396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/univers/default.nix b/pkgs/development/python-modules/univers/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +      url = "https://github.com/nexB/univers/commit/b74229cc1c8790287633cd7220d6b2e97c508302.patch";
> +      sha256 = "sha256-i6zWv9rAlwCMghd9g5FP6WIQLLDLYvp+6qJ1E7nfTSY=";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ setuptools-scm ];
> +  propagatedBuildInputs = [ attrs packaging pyparsing semantic-version semver ];
> +  checkInputs = [ black commoncode pytestCheckHook saneyaml ];

```suggestion
  checkInputs = [ commoncode pytestCheckHook saneyaml ];
```
we don't want to run linting tests.
