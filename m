From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-tools: init at 11.5.1
Date: Sat, 20 Nov 2021 21:15:51 +0000
Message-ID: <146267.rc753715209@nixpkgs.nixlore.dev>
In-Reply-To: <146267.rc753706994@nixpkgs.nixlore.dev>
References: <146267@nixpkgs.nixlore.dev> <146267.rc753706994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146267#discussion_r753715209
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/online-judge-tools/api-client.nix b/pkgs/development/python-modules/online-judge-tools/api-client.nix
> @@ -0,0 +1,41 @@
> +{ appdirs, beautifulsoup4, buildPythonPackage, colorlog, fetchFromGitHub, git
> +, jsonschema, lib, lxml, markdown, python, requests, substituteAll, toml }:
> +
> +let
> +  pythonEnv =
> +    python.withPackages (ps: with ps; [ colorlog jinja2 markdown toml ]);
> +in buildPythonPackage rec {

As we discussed https://github.com/NixOS/nixpkgs/pull/146267#discussion_r750499985, this is necessary for online-judge-tools to internally download [library-checker-problems](https://github.com/yosupo06/library-checker-problems) and invoke `generate.py` in it.

Is there a better way?
I already tried `propagatedBuildInputs` and it didn't work.
