From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.softlayer: 5.9.9 -> 6.1.0
Date: Sat, 09 Jul 2022 08:54:35 +0000
Message-ID: <180676.rc917244523@nixpkgs.nixlore.dev>
In-Reply-To: <180676.rc916752520@nixpkgs.nixlore.dev>
References: <180676@nixpkgs.nixlore.dev> <180676.rc916752520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180676#discussion_r917244523
X-GitHub-Login: onny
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

Thanks that fixed the one specific error :)
