From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs-10_x: remove
Date: Thu, 09 Jun 2022 00:10:27 +0000
Message-ID: <175637.c1150534329@nixpkgs.nixlore.dev>
In-Reply-To: <175637@nixpkgs.nixlore.dev>
References: <175637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175637#issuecomment-1150534329
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks Nixpkgs evaluation if aliases are disabled:
```
$ rg nodejs-10_x
pkgs/top-level/aliases.nix
939:  nodejs-10_x = throw "nodejs-10_X has been removed. Use a newer version instead."; # Added 2022-05-31

pkgs/servers/web-apps/cryptpad/generate.sh
9:nix-shell -I nixpkgs=../../../.. -p '(nodePackages.override { nodejs = nodejs-10_x; }).bower2nix' --run "bower2nix $cryptpadSrc/bower.json bower-packages.nix"

pkgs/applications/networking/cluster/spacegun/node-composition.nix
5:  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-10_x"}:

pkgs/misc/base16-builder/node-packages.nix
5:  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-10_x"}:

pkgs/tools/networking/airfield/node.nix
5:  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-10_x"}:
```
I got the following error when running `nixpkgs-review` with local evaluation:
```
error: attribute 'nodejs-10_x' missing

       at pkgs/tools/networking/airfield/node.nix:5:48:

            4|     inherit system;
            5|   }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-10_x"}:
             |                                                ^
            6|
       Did you mean one of nodejs-12_x, nodejs-14_x, nodejs-16_x or nodejs-18_x?
```
