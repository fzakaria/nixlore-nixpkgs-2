From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building singularity container very slow
Date: Thu, 05 May 2022 04:38:17 +0000
Message-ID: <171551.c1118152656@nixpkgs.nixlore.dev>
In-Reply-To: <171551@nixpkgs.nixlore.dev>
References: <171551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171551#issuecomment-1118152656
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, the following is running quickly for me:

```
with import (builtins.getFlake "github:nixos/nixpkgs") {};
with pkgs.singularity-tools;

buildImage {
  name = "test-container";
  runScript = "#!${stdenv.shell}\nexec /bin/sh $@";
  runAsRoot = ''
     #!${stdenv.shell}
     ${dockerTools.shadowSetup}
  '';
  diskSize = 1024*20;
  memSize = 1024*8;
  contents = [];
}
```

```
sh-5.1$ time nix build -f test.nix

real	0m11.287s
user	0m0.646s
sys	0m0.191s
```

I'll try an ubuntu machine and see what happens.
