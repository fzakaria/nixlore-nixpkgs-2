From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Tue, 03 Nov 2020 11:10:44 +0000
Message-ID: <102613.rc516588819@nixpkgs.nixlore.dev>
In-Reply-To: <102613.patch.90835a3658ff@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev> <102613.patch.90835a3658ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#discussion_r516588819
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -79,7 +79,7 @@ let
>        passthru = (oldAttrs.passthru or {})// {
>          pythonModule = python;
>          pythonPath = [ ]; # Deprecated, for compatibility.
> -        requiredPythonModules = computeRequiredPythonModules drv.propagatedBuildInputs;
> +        requiredPythonModules = computeRequiredPythonModules [ drv ] ++ drv.requiredPythonModules;

need parenthesis
