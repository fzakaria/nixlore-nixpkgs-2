From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package sets within derivations (i.e. `python3.pkgs`) are not spliced
Date: Sat, 11 Oct 2025 21:26:31 +0000
Message-ID: <211340.c3393669063@nixpkgs.nixlore.dev>
In-Reply-To: <211340@nixpkgs.nixlore.dev>
References: <211340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211340#issuecomment-3393669063
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A relate dissue, though not quite exactly the same:

When cross-compiling the python package is not spliced when you use `withPackages`. This is because it only uses `pythonOnHostForTarget`, rather than a spliced Python. So if a package requires Python at build time with some Python packages, you cannot use `withPackage`. You must do something like:

```nix
# Or depsBuildBuild
nativeBuildInputs = [
  python3Packages.python
  python3Packages.SomePackage
];
```
