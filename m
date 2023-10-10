From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Tue, 10 Oct 2023 21:25:38 +0000
Message-ID: <251465.c1756287308@nixpkgs.nixlore.dev>
In-Reply-To: <251465@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#issuecomment-1756287308
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcusramberg 

I left the default behaviour when you use vcpkg outside of manifest mode, so it will try to write into its root folder. You can send the argument to specifiy the install root:
```sh
$ vcpkg install fmt --x-install-root=$HOME/vcpkg_installed
```

When using vcpkg in manifest mode, you don't need to do that since it will automatically install in the build dir of your project.

I could make it so it installs into the mutable root in the user directory, but I figure we should not. The reason is that no other package manager in nix do that. Doing `npm install -g yarn` will fail with nix with an error that the nix store is not writable.

Python's pip will also fail if you try to install a package outside of a venv. Only recently it fails with an error that says that the environment is externally managed.

vcpkg's `install` command defaults to install globally, which should fail according to other package manager's behaviour.
