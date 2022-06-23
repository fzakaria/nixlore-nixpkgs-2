From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.adafruit-nrfutil: init at 0.5.3.post17
Date: Thu, 23 Jun 2022 21:57:26 +0000
Message-ID: <178558.rc905502043@nixpkgs.nixlore.dev>
In-Reply-To: <178558.rc903662982@nixpkgs.nixlore.dev>
References: <178558@nixpkgs.nixlore.dev> <178558.rc903662982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178558#discussion_r905502043
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adafruit-nrfutil/default.nix b/pkgs/development/python-modules/adafruit-nrfutil/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    click
> +    ecdsa
> +    behave
> +  ];
> +
> +  # package does not include tests
> +  doCheck = false;
> +

> The unit tests should eventually cover the testing (?)

Unit tests usually import the module but if the tests are not executed then `pythonImportsCheck` helps to ensure that the module can be imported.

It is a cheap check. It happens quite often that the tests have to be disabled due to whatever reason during the life-time of a package.
