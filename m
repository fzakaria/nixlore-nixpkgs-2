From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiopg: init at 1.2.1
Date: Mon, 03 May 2021 18:05:15 +0000
Message-ID: <121593.rc625265440@nixpkgs.nixlore.dev>
In-Reply-To: <121593.patch.e47dde2e2e9b@nixpkgs.nixlore.dev>
References: <121593@nixpkgs.nixlore.dev> <121593.patch.e47dde2e2e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121593#discussion_r625265440
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiopg/default.nix b/pkgs/development/python-modules/aiopg/default.nix
> @@ -0,0 +1,41 @@
> +{ lib
> +, async-timeout
> +, buildPythonPackage
> +, fetchFromGitHub
> +, psycopg2
> +, pythonOlder
> +}:

Slight nitpick, but convention is that the ordering for this typically goes:
* lib
* buildPythonPackage
* pythonOlder
* fetchers
* imports (e.g. async-timeout, psycopg2)
