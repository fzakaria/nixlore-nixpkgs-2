From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.numpy: 1.19.4 -> 1.20.1
Date: Wed, 03 Feb 2021 18:09:14 +0000
Message-ID: <111671.rc569635037@nixpkgs.nixlore.dev>
In-Reply-To: <111671.patch.83770cf16a06@nixpkgs.nixlore.dev>
References: <111671@nixpkgs.nixlore.dev> <111671.patch.83770cf16a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111671#discussion_r569635037
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikitlearn/default.nix b/pkgs/development/python-modules/scikitlearn/default.nix
> @@ -3,25 +3,39 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "scikit-learn";
>    version = "0.24.1";
>    # UnboundLocalError: local variable 'message' referenced before assignment
> -  disabled = stdenv.isi686;  # https://github.com/scikit-learn/scikit-learn/issues/5534
> +  disabled = pythonOlder "3.6" || stdenv.isi686;  # https://github.com/scikit-learn/scikit-learn/issues/5534

Can you put the two conditions on separate lines so it's clear which one the link applies to? What is the reason to disable it for Python < 3.6?
