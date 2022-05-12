From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-lightning: add missing torchmetrics dependency
Date: Thu, 12 May 2022 09:41:40 +0000
Message-ID: <172300.rc871175837@nixpkgs.nixlore.dev>
In-Reply-To: <172300.rc869030437@nixpkgs.nixlore.dev>
References: <172300@nixpkgs.nixlore.dev> <172300.rc869030437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172300#discussion_r871175837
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

Yes, you were right, I looked at the sources of the wrong revision
