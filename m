From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing any gcc version also installs version 10 and defaults to the latter
Date: Sat, 21 Aug 2021 05:01:27 +0000
Message-ID: <127249.c903058887@nixpkgs.nixlore.dev>
In-Reply-To: <127249@nixpkgs.nixlore.dev>
References: <127249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127249#issuecomment-903058887
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a common user error due to the way nix-shell works. `nix-shell -p pkg` doesn't give you *only* `pkg` - it drops you into a development shell containing stdenv and *additionally* the requested `pkg`. And our stdenv uses gcc 10, so that's why you're always seeing gcc 10.

I don't know a way to do what you want on the command-line, but you can use a shell.nix:
```
$ cat shell.nix 
with import <nixpkgs> {};
gcc11Stdenv.mkDerivation {
  name = "test";
  src = ./.;
}
$ nix-shell
$ gcc --version
gcc (GCC) 11.1.0
```
