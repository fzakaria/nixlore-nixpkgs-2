From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jpylyzer: skip `test_testfiles` by default
Date: Wed, 14 Dec 2022 23:39:52 +0000
Message-ID: <205846.rc1049075703@nixpkgs.nixlore.dev>
In-Reply-To: <205846.rc1048985091@nixpkgs.nixlore.dev>
References: <205846@nixpkgs.nixlore.dev> <205846.rc1048985091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205846#discussion_r1049075703
X-GitHub-Login: risicle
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

I'd rather like the ability to perform extended tests because the remaining tests don't actually exercise that much.
