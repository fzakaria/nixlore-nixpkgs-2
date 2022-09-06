From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.led-ble: init at 0.7.0
Date: Tue, 06 Sep 2022 11:18:56 +0000
Message-ID: <189976.rc963585156@nixpkgs.nixlore.dev>
In-Reply-To: <189976.patch.0dab669991cc@nixpkgs.nixlore.dev>
References: <189976@nixpkgs.nixlore.dev> <189976.patch.0dab669991cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189976#discussion_r963585156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/led-ble/default.nix b/pkgs/development/python-modules/led-ble/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace " --cov=led_ble --cov-report=term-missing:skip-covered" ""
> +  '';

```suggestion
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace " --cov=led_ble --cov-report=term-missing:skip-covered" ""
  '';

  nativeBuildInputs = [
    poetry-core
  ];

  propagatedBuildInputs = [
    async-timeout
    bleak
    bleak-retry-connector
    flux-led
  ];

  checkInputs = [
    pytestCheckHook
  ];

```
