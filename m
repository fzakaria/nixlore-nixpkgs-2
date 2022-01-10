From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cylp: init at 0.91.4
Date: Mon, 10 Jan 2022 12:47:27 +0000
Message-ID: <154026.rc781161873@nixpkgs.nixlore.dev>
In-Reply-To: <154026.rc780708335@nixpkgs.nixlore.dev>
References: <154026@nixpkgs.nixlore.dev> <154026.rc780708335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154026#discussion_r781161873
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cylp/default.nix b/pkgs/development/python-modules/cylp/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  checkInputs = [ pytestCheckHook ];
> +  pythonImportsCheck = [ "cylp" ];
> +  pytestFlagsArray = [ "-s" ];
> +
> +  preCheck = ''
> +    cd cylp/tests
> +    rm __init__.py

If the package does something funky with local imports, I've had luck with either moving the tests to a separate directory, or changing pytest's import more ``--import-mode=append``. For future reference: https://docs.pytest.org/en/6.2.x/pythonpath.html#import-modes
