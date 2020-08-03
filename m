From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jenkinsapi: fix build
Date: Mon, 03 Aug 2020 14:46:19 +0000
Message-ID: <91673.rc464461391@nixpkgs.nixlore.dev>
In-Reply-To: <91673.rc463447766@nixpkgs.nixlore.dev>
References: <91673@nixpkgs.nixlore.dev> <91673.rc463447766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91673#discussion_r464461391
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jenkinsapi/default.nix b/pkgs/development/python-modules/jenkinsapi/default.nix
> @@ -19,14 +22,19 @@ buildPythonPackage rec {
> [...]
> -  buildInputs = [ coverage mock nose unittest2 ];
> +  checkInputs = [ mock pycodestyle pylint pytest pytest-mock requests-kerberos toml ];
> +  checkPhase = ''
> +  pylint jenkinsapi
> +  pycodestyle
> +  # don't run tests that try to spin up jenkins, and a few more that are mysteriously broken
> +  py.test jenkinsapi_tests -k "not systests and not test_plugins and not test_view"
> +  '';

ooh nice, I didn't know/think of that
