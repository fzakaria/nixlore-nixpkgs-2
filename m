From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: remove unused dependencies
Date: Wed, 29 Jul 2020 20:31:36 +0000
Message-ID: <94108.c665910718@nixpkgs.nixlore.dev>
In-Reply-To: <94108@nixpkgs.nixlore.dev>
References: <94108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94108#issuecomment-665910718
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 Really appreciate the help maintaining this package, but you are wrong about buildInputs. They are available at runtime. See https://github.com/NixOS/nixpkgs/blob/c3c258c6fd0b70fcbe7141ff747b525c87dd9d20/pkgs/development/interpreters/python/mk-python-derivation.nix#L36

Also:

test.nix:
```
with import <nixpkgs> {};
stdenv.mkDerivation {
    name = "test";
    buildInputs = [ git ];
}
```
```
> nix-shell test.nix
$ git
[...]
```
The wxPython Phoenix (4.0==first phoenix release) team is very clear that these dependencies are for Phoenix:
>On Ubuntu the following development packages and their dependencies should be installed in order to build Phoenix. Other debian-like distros will probably also have these or similarly named packages available. Extrapolate other package names accordingly for other linux distributions or other unixes.
