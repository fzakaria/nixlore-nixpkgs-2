From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.importlib-metadata: fix cross
Date: Tue, 22 Mar 2022 18:51:21 +0000
Message-ID: <165254.rc832518917@nixpkgs.nixlore.dev>
In-Reply-To: <165254.rc832349752@nixpkgs.nixlore.dev>
References: <165254@nixpkgs.nixlore.dev> <165254.rc832349752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165254#discussion_r832518917
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/importlib-metadata/default.nix b/pkgs/development/python-modules/importlib-metadata/default.nix
> @@ -22,6 +23,7 @@ buildPythonPackage rec {
>    };
>  
>    nativeBuildInputs = [
> +    setuptools

I'd rather not have those conditionals to keep the difference between cross vs native small.  They're also error prone — in this case we'd actually want `hostPlatform != buildPlatform`.
