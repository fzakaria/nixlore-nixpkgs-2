From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pandoc-include: init at 1.2.0
Date: Sat, 19 Mar 2022 16:45:49 +0000
Message-ID: <164552.c1073041846@nixpkgs.nixlore.dev>
In-Reply-To: <164552@nixpkgs.nixlore.dev>
References: <164552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164552#issuecomment-1073041846
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this should be considered an application, i.e. not intended to be imported and used in a python program. If so, you should use `buildPythonApplication` instead and move the definition to `pkgs/top-level/all-packages.nix`.

This is what the manual says about it:

> The buildPythonApplication function is practically the same as buildPythonPackage. The main purpose of this function is to build a Python package where one is interested only in the executables, and not importable modules. For that reason, when adding this package to a python.buildEnv, the modules won’t be made available.

> All Python packages reside in pkgs/top-level/python-packages.nix and all applications elsewhere.
