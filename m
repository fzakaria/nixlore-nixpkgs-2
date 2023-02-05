From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages: don't depend on contextlib2
Date: Sun, 05 Feb 2023 18:17:59 +0000
Message-ID: <214700.rc1096778676@nixpkgs.nixlore.dev>
In-Reply-To: <214700.rc1096662817@nixpkgs.nixlore.dev>
References: <214700@nixpkgs.nixlore.dev> <214700.rc1096662817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214700#discussion_r1096778676
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/schema/default.nix b/pkgs/development/python-modules/schema/default.nix
> @@ -19,8 +19,12 @@ buildPythonPackage rec {
> [...]
> -  propagatedBuildInputs = [
> -    contextlib2
> +  nativeBuildInputs = [
> +    pythonRelaxDepsHook
> +  ];
> +
> +  pythonRemoveDeps = [
> +    "contextlib2"

Feel free to make a PR.
