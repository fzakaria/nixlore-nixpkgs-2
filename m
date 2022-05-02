From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: how to get texdoc to work?
Date: Mon, 02 May 2022 16:48:15 +0000
Message-ID: <118757.c1115113547@nixpkgs.nixlore.dev>
In-Reply-To: <118757@nixpkgs.nixlore.dev>
References: <118757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118757#issuecomment-1115113547
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, texdoc works without much troubles (NixOs unstable 1ffba9f2f68), including when I install the documentation for all packages (by default, it just comes with 30 docs, when I install the documentation for all packages I have 9393 docs):
```
    ((texlive.combine {
      inherit (texlive) scheme-full;
      pkgFilter = pkg: lib.elem pkg.tlType [ "run" "bin" "doc" ];
    })
```
Demo:
```
# List all documentation entries:
$ texdoc -l .
9393 results. Display them all? (y/N) N
$ texdoc pgf
# opens documentation for tikz/pgf ! :-D
```
However, I hit two compilation errors that I needed to solve to make this work:
- first I needed to increase the maximum number of open files https://github.com/NixOS/nixpkgs/issues/171218
- I needed to ignore the collisions https://github.com/NixOS/nixpkgs/issues/171230
 
To avoid these issues, I actually need to add to my configuration:
```
  security.pam.loginLimits = [{
    domain = "*";
    type = "soft";
    item = "nofile";
    value = "262144";
  }];
```
then switch to make sure this will be applied on the next compilation, then I add texlive allowing collisions :
```
  environment.systemPackages = with pkgs; [
    ((texlive.combine {
      inherit (texlive) scheme-full;
      pkgFilter = pkg: lib.elem pkg.tlType [ "run" "bin" "doc" ];
    }).override (args: { ignoreCollisions = true; }))
   # ...
  ];
```
