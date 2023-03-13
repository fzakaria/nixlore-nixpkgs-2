From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdirsyncer: 0.19.0->0.19.1
Date: Mon, 13 Mar 2023 01:41:06 +0000
Message-ID: <220533.rc1133369236@nixpkgs.nixlore.dev>
In-Reply-To: <220533.patch.16a5e2dd58f8@nixpkgs.nixlore.dev>
References: <220533@nixpkgs.nixlore.dev> <220533.patch.16a5e2dd58f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220533#discussion_r1133369236
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
> @@ -53,11 +32,13 @@ buildPythonPackage rec {
> [...]
> -  nativeBuildInputs = [
> -    setuptools-scm
> +  nativeBuildInputs = with python3Packages; [
> +    pythonRelaxDepsHook
>    ];
>  
> -  nativeCheckInputs = [
> +  pythonRelaxDeps = true;

Be specific on the exact packages to relax, e.g. `pythonRelaxDeps = [ "foo" ];`
