From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hepmc3: 3.2.0 -> 3.2.2
Date: Thu, 02 Jul 2020 22:51:39 +0000
Message-ID: <92078.c653251352@nixpkgs.nixlore.dev>
In-Reply-To: <92078@nixpkgs.nixlore.dev>
References: <92078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92078#issuecomment-653251352
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You remove the explicit `python` dependency, which means that you treat interpreter propagation as a useful feature that we should rely on, but then you remove `pythonPackages.numpy` from `propagatedBuildInputs` and motivate that by saying that the users will not expect interpreter to be propagated. I would really like some clarification on what is our stance on interpreter propagation before starting changing things back and forth.

I'm coming from the user's perspective. It's surprising to have the interpreter I didn't ask for  in my nix-shell environment, but for the build environment, i feel like it's much less surprising to have the interpreter present.

If I had the following shell.nix:
```
with import <nixpkgs> {};

pkgs.mkShell {
  buildInputs = [
    python37
    root
  ];
}
```
I would expect to have python37 as my python interpreter, and for `root` to not bleed into my environment.
```
[15:50:52] jon@nixos ~/projects/nixpkgs (master)
$ nix-shell --pure -p "with import ./. {}; [ root python37 ]"

[nix-shell:~/projects/nixpkgs]$ python --version
Python 3.8.3
...
[15:51:20] jon@nixos ~/projects/nixpkgs (bump-hepmc3)
$ nix-shell --pure -p "with import ./. {}; [ root python37 ]"

[nix-shell:~/projects/nixpkgs]$ python --version
Python 3.7.7
```
