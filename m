From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.softlayer: 5.9.9 -> 6.1.0
Date: Fri, 08 Jul 2022 12:05:11 +0000
Message-ID: <180676.rc916752520@nixpkgs.nixlore.dev>
In-Reply-To: <180676.patch.d921864be307@nixpkgs.nixlore.dev>
References: <180676@nixpkgs.nixlore.dev> <180676.patch.d921864be307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180676#discussion_r916752520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/softlayer/default.nix b/pkgs/development/python-modules/softlayer/default.nix
> @@ -43,6 +53,13 @@ buildPythonPackage rec {
> [...]
>      tkinter
> +    zeep
> +  ];
> +
> +  disabledTestPaths = [
> +    # Fails to create directory
> +    # Permission denied: '/homeless-shelter'
> +    "tests/transports/soap_tests.py"

Please try ``export HOME=$(mktemp -d)`` in preCheck.
