From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] python3Packages.pywbem: restore
Date: Tue, 01 Sep 2020 21:36:36 +0000
Message-ID: <96929.c685147277@nixpkgs.nixlore.dev>
In-Reply-To: <96929@nixpkgs.nixlore.dev>
References: <96929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96929#issuecomment-685147277
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg will consistently fail, since these are missing on the target branch, was able to verify that they work locally by doing:
```
$ curl -o outpaths.nix https://raw.githubusercontent.com/NixOS/ofborg/released/ofborg/src/outpaths.nix
$ GC_INITIAL_HEAP_SIZE=4g nix-env -f ./outpaths.nix -qaP --no-name --out-path --arg checkMeta true > out-paths
```
