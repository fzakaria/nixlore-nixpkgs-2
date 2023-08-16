From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: replace --no-clobber with --update=none
Date: Wed, 16 Aug 2023 14:46:36 +0000
Message-ID: <248735.c1680756229@nixpkgs.nixlore.dev>
In-Reply-To: <248735@nixpkgs.nixlore.dev>
References: <248735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248735#issuecomment-1680756229
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can verify that the build wasn't working before, and it builds successfully now:
```console
$ nix build github:nixos/nixpkgs#dockerTools.examples.mergedBashAndRedis
error: builder for '/nix/store/dzgk4a44dr3dq06f51cblaqkh0800si9-merge-docker-images.drv' failed with exit code 1;
       last 5 log lines:
       > cp: not replacing 'image/df09771ccc2069ed18c28c1fbcfbb6fad50c5f9c891acd9026c08c7e88d4e336/VERSION'
       > cp: not replacing 'image/df09771ccc2069ed18c28c1fbcfbb6fad50c5f9c891acd9026c08c7e88d4e336/json'
       > cp: not replacing 'image/df09771ccc2069ed18c28c1fbcfbb6fad50c5f9c891acd9026c08c7e88d4e336/layer.tar'
       > cp: not replacing 'image/manifest.json'
       > cp: not replacing 'image/repositories'
       For full logs, run 'nix log /nix/store/dzgk4a44dr3dq06f51cblaqkh0800si9-merge-docker-images.drv'.
$ nix build .#dockerTools.examples.mergedBashAndRedis
```
