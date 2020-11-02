From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: image builds (post #91084) fail when multiple are run at once
Date: Mon, 02 Nov 2020 22:20:49 +0000
Message-ID: <102494.c720757098@nixpkgs.nixlore.dev>
In-Reply-To: <102494@nixpkgs.nixlore.dev>
References: <102494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102494#issuecomment-720757098
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for reporting the issue.

However, I can not reproduce it on my system. I prepared this file which builds five images at the same time:

```nix
{ arg }:

let
nixpkgs = ../github.com/nixos/nixpkgs;
pkgs = import nixpkgs {};
in
builtins.map
  (i: pkgs.dockerTools.buildLayeredImage {
    name = "testfoo-${i}";
    maxLayers = 4;
    tag = "latest";
    contents = [
      (pkgs.writeScriptBin "test" "echo ${arg}")
      pkgs.qt4
    ];
  })
  (builtins.map
    (i: "${arg}-${toString i}")
    (pkgs.lib.range 0 5))
```

And called it with `nix-build repro.nix --argstr arg $RANDOM  --builders "" -j 5`, but the build finished successfully.

Since Nix runs the builds inside a sandbox, it should be unlikely for different builds to affect each other. However, I suspect that a system resource issue might cause this:

* Maybe your system is going out-of-memory, and it causes something to fail.
* Or, running multiple builds at the same time slows down some process which surfaces a concurrency issue.

But unfortunately, it is hard for me to figure out the reason without a reproducer, or more details.

Could also post:

* If your system is approaching its memory limits
* If you can reliably reproduce it with using smaller docker images (eg. the example I posted above)
* The full log of the build, in case there is a clue hidden there. If this is not possible, could you double check if there is anything pointing out to a failing thread or another Python exception.
