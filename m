From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nvidia-ml-py: init 11.515.48
Date: Sat, 01 Oct 2022 19:04:09 +0000
Message-ID: <189028.c1264454343@nixpkgs.nixlore.dev>
In-Reply-To: <189028@nixpkgs.nixlore.dev>
References: <189028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189028#issuecomment-1264454343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or
> 
> ```nix
> buildPythonPackage {
>     # ...
>     patches = [
>         (writeText "0001-locate-libnvidia-ml.so.1-on-NixOS.patch" ''
>             ...
>         '')
>     ];
>     # ...
> }
> ```

Please don't do that. It needlessly creates a derivation.

> Last thing to choose is whether we account for the value of addOpenGLRunpath.driverLink right now, or later in https://github.com/NixOS/nixpkgs/pull/158079

This is a WIP RFC. Please don't adopt to it yet. It might change or not come into place for a few more months.
