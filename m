From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-lightning: add missing torchmetrics dependency
Date: Tue, 10 May 2022 10:56:00 +0000
Message-ID: <172300.rc869099304@nixpkgs.nixlore.dev>
In-Reply-To: <172300.rc869030437@nixpkgs.nixlore.dev>
References: <172300@nixpkgs.nixlore.dev> <172300.rc869030437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172300#discussion_r869099304
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-lightning/default.nix b/pkgs/development/python-modules/pytorch-lightning/default.nix
> @@ -35,6 +41,10 @@ buildPythonPackage rec {
>    # models, which doesn't work in the sandbox.
>    doCheck = false;
>  
> +  pipInstallFlags = [
> +    "--no-deps" # pipInstallPhase fails looking for setuptools

- There doesn't seem to be anything to patch in this package (only `pyproject.toml` mentions setuptools as a requirement, but removing that doesn't help with the error; and tbh, this sort of absurd errors is why I'd rather not rely on pip for checking dependencies)
- Repacking the wheel sounds like too big of a hammer to implement at a single sdist package level.
- My concern is just to fix pytorch-lightning which is broken right now
