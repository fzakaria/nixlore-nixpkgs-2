From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] node-packages: updates, including node2nix 1.9.0
Date: Fri, 22 Jan 2021 09:47:40 +0000
Message-ID: <110394.c765280862@nixpkgs.nixlore.dev>
In-Reply-To: <110394@nixpkgs.nixlore.dev>
References: <110394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110394#issuecomment-765280862
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we need to first update node2nix and then regenerate this file with it. I am not sure how to do that except running it twice and hope that it works.

Right, so we can reproduce the problem with:

```
curl -o outpaths.nix https://raw.githubusercontent.com/NixOS/ofborg/released/ofborg/src/outpaths.nix
GC_INITIAL_HEAP_SIZE=4g nix-env -f ./outpaths.nix -qaP --no-name --out-path --arg checkMeta true > out-paths
```

... and then use that to fix all 31 places where we generated files with node2nix 1.8.0 but modified the generated file to point to /pkgs/development/node-packages/node-env.nix (which we're now updating to 1.9.0.

Alternatively we could keep 2 versions of `node-env.nix` (a 1.8.0 and a 1.9.0) around, but let's not do that if we can avoid it.
