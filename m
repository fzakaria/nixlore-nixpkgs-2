From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jpylyzer: skip `test_testfiles` by default
Date: Wed, 14 Dec 2022 21:24:10 +0000
Message-ID: <205846.rc1048985091@nixpkgs.nixlore.dev>
In-Reply-To: <205846.patch.8570864ba0b9@nixpkgs.nixlore.dev>
References: <205846@nixpkgs.nixlore.dev> <205846.patch.8570864ba0b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205846#discussion_r1048985091
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jpylyzer/default.nix b/pkgs/development/python-modules/jpylyzer/default.nix
> @@ -33,19 +37,23 @@ in buildPythonPackage rec {
> [...]
>    pythonImportsCheck = [ "jpylyzer" ];
>  
>    disallowedReferences = [ testFiles ];
>  
> +  passthru.tests = {
> +    withFullCheck = jpylyzer.override { doFullCheck = true; };
> +  };
> +

I am not sure we even need this. I would be fine with just disabling the test
