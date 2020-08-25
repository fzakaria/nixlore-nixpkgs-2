From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: Allow to use any debugger
Date: Tue, 25 Aug 2020 23:33:45 +0000
Message-ID: <95870.c680319797@nixpkgs.nixlore.dev>
In-Reply-To: <95870@nixpkgs.nixlore.dev>
References: <95870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95870#issuecomment-680319797
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, your IRC question is very different:
> Could someone explain the difference between `nix-shell -p python3Packages.some_package` and `nix-shell -p 'python.withPackages(ps: with ps; [ some_package ])'` to me? 

`nix-shell -p python3Packages.some_package` will propagate the package using `$PYTHONPATH`, this is useful while building a python package as you don't care to keep around the environment. 

`python.withPackages(ps: with ps; [ some_package ])` will do a `buildEnv` in which all the packages are symlinkjoin'd into a single `site-packages` environment. This can be thought of having an entire "virtual environment" created for the resulting python interpreter, and thus you can pass around an interpreter along with all the required packages. An example can be found https://github.com/NixOS/nixpkgs/blob/4dee731f4a4175d28db91cdd02e92ba066c49c8b/pkgs/tools/misc/clipster/default.nix#L15
