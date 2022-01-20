From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.co2signal: init at 0.4.2
Date: Thu, 20 Jan 2022 13:07:42 +0000
Message-ID: <155848.rc788745807@nixpkgs.nixlore.dev>
In-Reply-To: <155848.patch.fa3190a16cc0@nixpkgs.nixlore.dev>
References: <155848@nixpkgs.nixlore.dev> <155848.patch.fa3190a16cc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155848#discussion_r788745807
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/co2signal/default.nix b/pkgs/development/python-modules/co2signal/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit version;
> +    pname = "CO2Signal";
> +    hash = "sha256-8YdYbknLICRrZloGUZuscv5e1LIDZBcCPKZs6EMaNuo=";
> +  };
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  pythonImportsCheck = [ "CO2Signal" ];

```suggestion
  # Modules has no tests
  doCheck = false;

  pythonImportsCheck = [ "CO2Signal" ];
```

```bash
[...]
writing manifest file 'CO2Signal.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
Finished executing setuptoolsCheckPhase
/nix/store/iy0g2cxkx7z70b1b6yg7zrcmnxm82mpy-python3.10-co2signal-0.4.2
```
