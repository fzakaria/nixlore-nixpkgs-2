From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozillavpn: init at 2.7.1
Date: Wed, 19 Jan 2022 01:35:28 +0000
Message-ID: <147975.rc787282438@nixpkgs.nixlore.dev>
In-Reply-To: <147975.rc787277858@nixpkgs.nixlore.dev>
References: <147975@nixpkgs.nixlore.dev> <147975.rc787277858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147975#discussion_r787282438
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mozillavpn/default.nix b/pkgs/tools/networking/mozillavpn/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +  glean_parser_4_1_1 = python3.pkgs.buildPythonPackage rec {
> +    pname = "glean_parser";
> +    version = "4.1.1";
> +    src = python3.pkgs.fetchPypi {
> +      inherit pname version;
> +      hash = "sha256-4noazRqjjJNI2kTO714kSp70jZpWmqHWR2vnkgAftLE=";
> +    };
> +    buildInputs = with python3.pkgs; [ pytest-runner setuptools-scm ];

Upstream really [requires](https://github.com/mozilla/glean_parser/blob/v4.1.1/setup.py#L37) `pytest-runner` at build time. Otherwise it tries to download it.
