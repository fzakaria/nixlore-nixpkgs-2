From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.pytest-xdist: add hook to add flags
Date: Thu, 31 Mar 2022 09:11:22 +0000
Message-ID: <166486.rc839364471@nixpkgs.nixlore.dev>
In-Reply-To: <166486.patch.7653d282a04f@nixpkgs.nixlore.dev>
References: <166486@nixpkgs.nixlore.dev> <166486.patch.7653d282a04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166486#discussion_r839364471
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-xdist/default.nix b/pkgs/development/python-modules/pytest-xdist/default.nix
> @@ -25,9 +26,11 @@ buildPythonPackage rec {
>    buildInputs = [
>      pytest
>    ];
> -  checkInputs = [ pytestCheckHook filelock ];
> +  checkInputs = [ pytestCheckHook filelock pexpect ];
>    propagatedBuildInputs = [ execnet pytest-forked psutil ];
>  
> +  pytestFlagsArray = [ "-n $NIX_BUILD_CORES" "--forked" ]; # pytest can already use xdist at this point

Doesn't this duplicate what happens in the setup hook?
