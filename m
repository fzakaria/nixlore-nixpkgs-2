From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozillavpn: init at 2.7.1
Date: Thu, 20 Jan 2022 02:18:47 +0000
Message-ID: <147975.rc788296805@nixpkgs.nixlore.dev>
In-Reply-To: <147975.rc787277858@nixpkgs.nixlore.dev>
References: <147975@nixpkgs.nixlore.dev> <147975.rc787277858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147975#discussion_r788296805
X-GitHub-Login: SuperSandro2000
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

Yeah but general rule is to throw pytest-runner out the window and patch it out since it is useless in nix.
