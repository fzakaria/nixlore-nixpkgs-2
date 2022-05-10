From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-lightning: add missing torchmetrics dependency
Date: Tue, 10 May 2022 13:14:03 +0000
Message-ID: <172300.rc869220183@nixpkgs.nixlore.dev>
In-Reply-To: <172300.rc869030437@nixpkgs.nixlore.dev>
References: <172300@nixpkgs.nixlore.dev> <172300.rc869030437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172300#discussion_r869220183
X-GitHub-Login: SuperSandro2000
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

That is not witchcraft, we are just not on the latest version and github search only searches master https://github.com/PyTorchLightning/pytorch-lightning/blob/1.5.10/requirements.txt#L14
