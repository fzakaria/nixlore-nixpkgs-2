From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbo: init at 0.2.1
Date: Fri, 30 Apr 2021 00:12:13 +0000
Message-ID: <121061.rc623504440@nixpkgs.nixlore.dev>
In-Reply-To: <121061.rc622619288@nixpkgs.nixlore.dev>
References: <121061@nixpkgs.nixlore.dev> <121061.rc622619288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121061#discussion_r623504440
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nimbo/default.nix b/pkgs/development/python-modules/nimbo/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, fetchFromGitHub, python3, awscli }:
> +
> +python3.pkgs.buildPythonApplication rec {

> This is a python application and is called from `all-packages.nix`, I don't know if I can use this style of arguments unless it's called from `python-packages.nix`?

If you want this as a module and an application, do you mind adding the following to `pkgs/top-level/all-packages.nix`:
```
  <pkg-name> = with python3Packages; toPythonApplication <python-module>;
```
More information on this can be found [here](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#topythonapplication-function)

If you want it just as an application, then it shouldn't go into `python-modules`, but a related `pkgs/` directory.
