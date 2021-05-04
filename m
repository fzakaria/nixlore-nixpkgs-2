From: "ahldr" <ahldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init nimbo at 0.2.4
Date: Tue, 04 May 2021 12:48:00 +0000
Message-ID: <121633.rc625750846@nixpkgs.nixlore.dev>
In-Reply-To: <121633.rc625426595@nixpkgs.nixlore.dev>
References: <121633@nixpkgs.nixlore.dev> <121633.rc625426595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121633#discussion_r625750846
X-GitHub-Login: ahldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nimbo/default.nix b/pkgs/development/python-modules/nimbo/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, python3, fetchFromGitHub, awscli }:
> +python3.pkgs.buildPythonApplication rec {

Now I'm confused then, I'll try and explain what I understand to be true and hopefully you can tell me where I'm stupid.
The [official docs](https://nixos.org/manual/nixpkgs/stable/#contributing) say:
> - Python libraries are called from python-packages.nix and packaged with buildPythonPackage. The expression of a library should be in pkgs/development/python-modules/<name>/default.nix. Libraries in pkgs/top-level/python-packages.nix are sorted quasi-alphabetically to avoid merge conflicts.
> - Python applications live outside of python-packages.nix and are packaged with buildPythonApplication.

Then as nimbo is a python application, it should live outside of `python-packages.nix` i.e. in `all-packages.nix`, but if I'm importing all the python packages individually then the only place that it works is if the `callPackage` call is in `python-packages.nix`? I looked at how black did this and it is defined in `python-packages.nix` _and_ `all-packages.nix` with:
```
  black = with python3Packages; toPythonApplication black;
```
Which is what I changed nimbo to do in the latest commit. Also, I'm extra confused because I can only find black at the path `./pkgs/development/python-modules/black`, I don't understand what you mean that it's packaged outside of `python-modules`. I only switched to the `with python3.pkgs` method of packaging on the recommendation of @fabaff in the previous PR #121061, I'm only trying to follow the advice given to me by the docs and members here, but it's proving impossible to follow them all, I don't know what's correct anymore 😰.
