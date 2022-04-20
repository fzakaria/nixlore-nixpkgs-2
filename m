From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dm-tree: fix gcc11 build due to abseil-cpp version mismatch
Date: Wed, 20 Apr 2022 17:53:45 +0000
Message-ID: <169463.c1104245703@nixpkgs.nixlore.dev>
In-Reply-To: <169463@nixpkgs.nixlore.dev>
References: <169463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169463#issuecomment-1104245703
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following error running nixpkgs-review:
```
$ nix-env --option system x86_64-linux -f /home/ubuntu/.cache/nixpkgs-review/pr-169463/nixpkgs -qaP --xml --out-path --show-trace
error: undefined variable 'dateutil'

       at /home/ubuntu/.cache/nixpkgs-review/pr-169463/nixpkgs/pkgs/tools/admin/awscli2/default.nix:55:5:

           54|     wcwidth
           55|     dateutil
             |     ^
           56|     jmespath

       … while evaluating 'chooseDevOutputs'

       at /home/ubuntu/.cache/nixpkgs-review/pr-169463/nixpkgs/lib/attrsets.nix:609:22:

          608|   /* Pick the outputs of packages to place in buildInputs */
          609|   chooseDevOutputs = drvs: builtins.map getDev drvs;
             |                      ^
          610|

       … from call site

       … while evaluating the attribute 'propagatedBuildInputs' of the derivation 'awscli2-2.5.6'

       at /home/ubuntu/.cache/nixpkgs-review/pr-169463/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'out.outPath'

       at /home/ubuntu/.cache/nixpkgs-review/pr-169463/nixpkgs/lib/customisation.nix:204:13:

          203|             drvPath = assert condition; drv.${outputName}.drvPath;
          204|             outPath = assert condition; drv.${outputName}.outPath;
             |             ^
          205|           };

       … while querying the derivation named 'awscli2-2.5.6'
https://github.com/NixOS/nixpkgs/pull/169463 failed to build
$ git worktree prune
```
Not clear to me what is causing this tho... your changes look innocent afaict
