From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.proxy-py: disable failing tests
Date: Sat, 19 Nov 2022 16:03:05 +0000
Message-ID: <201921.rc1027109634@nixpkgs.nixlore.dev>
In-Reply-To: <201921.patch.3e9a7c117efd@nixpkgs.nixlore.dev>
References: <201921@nixpkgs.nixlore.dev> <201921.patch.3e9a7c117efd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201921#discussion_r1027109634
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proxy-py/default.nix b/pkgs/development/python-modules/proxy-py/default.nix
> @@ -46,20 +54,22 @@ buildPythonPackage rec {
> [...]
> -  '';
> -
>    pythonImportsCheck = [
>      "proxy"
>    ];
>  
> +  disabledTests = [
> +    # Test want to generate a certificate to use

Generating a certificate doesn't sound like a problem to me. Please clarify.
