From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.palace: init at 0.2.5
Date: Fri, 30 Jul 2021 04:17:41 +0000
Message-ID: <131973.rc679635937@nixpkgs.nixlore.dev>
In-Reply-To: <131973.rc679406206@nixpkgs.nixlore.dev>
References: <131973@nixpkgs.nixlore.dev> <131973.rc679406206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131973#discussion_r679635937
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/palace/default.nix b/pkgs/development/python-modules/palace/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ cython ];
> +  propagatedBuildInputs = [ alure2 ] ++ lib.optionals (pythonOlder "3.8") [
> +    typing-extensions
> +  ];
> +
> +  doCheck = false; # FIXME: tests need an audio device

All tests fail without an audio device, but I added `pythonImportsCheck`.
