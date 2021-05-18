From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flufl_lock: fix darwin build
Date: Tue, 18 May 2021 15:26:11 +0000
Message-ID: <122689.rc634495211@nixpkgs.nixlore.dev>
In-Reply-To: <122689.rc634265808@nixpkgs.nixlore.dev>
References: <122689@nixpkgs.nixlore.dev> <122689.rc634265808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122689#discussion_r634495211
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flufl/lock.nix b/pkgs/development/python-modules/flufl/lock.nix
> @@ -14,6 +14,11 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [ atpublic psutil ];
>    checkInputs = [ pytestCheckHook pytestcov sybil ];
>  
> +  # disable code coverage checks for all OS. Upstream does not enforce these
> +  # checks on Darwin, and code coverage cannot be imporved downstream nor is it

> Disabling cov is a now common thing to do for python packages.

I didn't know that (nor did anyone else explicitly say so on the thread above), so I think this comment is still helpful to people like me. I can fix the typo.
