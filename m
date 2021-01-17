From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hug: disable broken marshmallow tests
Date: Sun, 17 Jan 2021 12:00:35 +0000
Message-ID: <109615.rc559171256@nixpkgs.nixlore.dev>
In-Reply-To: <109615.rc559170404@nixpkgs.nixlore.dev>
References: <109615@nixpkgs.nixlore.dev> <109615.rc559170404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109615#discussion_r559171256
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hug/default.nix b/pkgs/development/python-modules/hug/default.nix
> @@ -20,19 +20,29 @@ buildPythonPackage rec {
> [...]
>    propagatedBuildInputs = [ falcon requests ];
>  
> -  checkInputs = [ mock marshmallow pytest numpy ];
> -  checkPhase = ''
> -    mv hug hug.hidden
> -    # some tests attempt network access
> -    PATH=$out/bin:$PATH pytest -k "not (test_request or test_datagram_request)"
> +  checkInputs = [ mock marshmallow pytestCheckHook pytestrunner numpy ];

I tried to remove it and the build stopped working with this error during `setuptoolsBuildPhase`:
```
ERROR: Could not find a version that satisfies the requirement pytest-runner
ERROR: No matching distribution found for pytest-runner
```
