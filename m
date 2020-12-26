From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vtk: clean up / reduce code repetition
Date: Sat, 26 Dec 2020 10:44:39 +0000
Message-ID: <107617.rc548969775@nixpkgs.nixlore.dev>
In-Reply-To: <107617.patch.4b59bae7a456@nixpkgs.nixlore.dev>
References: <107617@nixpkgs.nixlore.dev> <107617.patch.4b59bae7a456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107617#discussion_r548969775
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -0,0 +1,98 @@
> [...]
> +}:
> +
> +let
> +  inherit (lib) optionalString optionals optional;
> +
> +  pythonMajor = if pythonInterpreter.isPy3 then "3" else if pythonInterpreter.isPy2 then "2" else throw "vtk: vtk only supports python 2.x and 3.x";
> +
> +  maybeToPythonModule = if enablePython then pythonInterpreter.pkgs.toPythonModule else lib.id;

What's the advantage of moving `toPythonModule` and thereby deviating from the common approach? I think its important that contributors to `python-packages.nix` see they need to use `toPythonModule` in case of bindings, to reduce the chance in forgetting to add that.
