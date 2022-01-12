From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailor, cvs2svn: switch to pypy2
Date: Wed, 12 Jan 2022 14:08:18 +0000
Message-ID: <154752.rc783106546@nixpkgs.nixlore.dev>
In-Reply-To: <154752.patch.e0a15f263dbf@nixpkgs.nixlore.dev>
References: <154752@nixpkgs.nixlore.dev> <154752.patch.e0a15f263dbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154752#discussion_r783106546
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/cvs2svn/default.nix b/pkgs/applications/version-management/cvs2svn/default.nix
> @@ -16,7 +16,7 @@ python2Packages.buildPythonApplication  rec {
>  
>    checkInputs = [ subversion git breezy ];
>  
> -  checkPhase = "python run-tests.py";
> +  checkPhase = "pypy2 run-tests.py";

```suggestion
  checkPhase = "${pypy2Packages.python.interpreter} run-tests.py";
```
