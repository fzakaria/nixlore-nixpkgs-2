From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-mitm: 2.1.0 -> 3.0.1
Date: Thu, 22 Dec 2022 16:08:29 +0000
Message-ID: <207247.c1363014543@nixpkgs.nixlore.dev>
In-Reply-To: <207247@nixpkgs.nixlore.dev>
References: <207247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207247#issuecomment-1363014543
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know how to generate the hash value

This package has an update script, it will figure out latest version from the github api and also update the hash for you. To use it:

```sh
# ... assume you have nix installed (nix can be installed on non-nixos) and nixpkgs cloned
cd /path/to/nixpkgs
nix-shell maintainers/scripts/update.nix --argstr package python310Packages.ssh-mitm
# ... both the version and the hash should be updated now, if the update contains build changes, address them
vi pkgs/development/python-modules/ssh-mitm/default.nix
# ... now build the package
nix-build -A ssh-mitm
# ... test the build result
./result/bin/ssh-mitm --version
# ... commit the changes and force push the branch
```

Or if the update script doen't work for some reason, you can just manually change the `version` then change the `hash` to a wrong one like `sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=` (you cannot skip this step) and try to build it `nix-build -A ssh-mitm`. You should be able to get the correct hash in the error logs.

The commit message should be `ssh-mitm: 2.1.0 -> 3.0.1` or `python310Packages.ssh-mitm: 2.1.0 -> 3.0.1` (both should be fine according to git [history](https://github.com/NixOS/nixpkgs/commits/master/pkgs/development/python-modules/ssh-mitm/default.nix)), please take a look at [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) for more info :bow:

> Is it the hash value (SHA-256) from the source archive?

The hash is calculated **after** unpacking the source.
