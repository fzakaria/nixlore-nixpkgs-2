From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Sat, 12 Dec 2020 21:13:26 +0000
Message-ID: <89775.c743879477@nixpkgs.nixlore.dev>
In-Reply-To: <89775@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#issuecomment-743879477
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jakubgs I generally use another (stable) nixpkgs and do something like this.

**EDIT:** This has been added to the example shell.nix.

(Note that you can also pin nixpkgs)
```nix
{
  pkgs ? import <nixpkgs> {},
  pkgs_i686 ? import <nixpkgs> { system = "i686-linux"; }
}:

with pkgs;

let
  androidEnvNixpkgs = fetchTarball {
    name = "androidenv";
    url = "https://github.com/nixpkgs/archive/1cb126ac8985052476ddff57f2e89b5de37d021d.tar.gz";
    sha256 = "...";
  };

  androidEnv = callPackage "${androidEnvNixpkgs}/pkgs/development/mobile/androidenv" {
    inherit pkgs pkgs_i686;
    licenseAccepted = true;
  };

  androidComposition = androidEnv.composeAndroidPackages {...};
in
mkShell {
  # ...
}
```
FWIW I had the same issue ever since I rebased it against master. Looks like lots of instability and rebuilds, which happens on master... but this is how to use it in your shell.nix without depending on the rest of nixpkgs (which it really shouldn't, androidenv is pretty self contained).

When this gets merged into master, any commit hash after the merge should work.
