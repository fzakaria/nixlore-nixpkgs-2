From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Mon, 09 Oct 2023 21:35:14 +0000
Message-ID: <258328.c1753917411@nixpkgs.nixlore.dev>
In-Reply-To: <258328@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#issuecomment-1753917411
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Madouura the latest push broke eval:
```
error:
       … from call site

         at /local/home/bemeurer/.cache/nixpkgs-review/pr-258328-1/nixpkgs/pkgs/top-level/all-packages.nix:38798:10:

        38797|
        38798|   cp2k = callPackage ../applications/science/chemistry/cp2k { };
             |          ^
        38799|

       … while calling 'callPackageWith'

         at /local/home/bemeurer/.cache/nixpkgs-review/pr-258328-1/nixpkgs/lib/customisation.nix:122:35:

          121|   */
          122|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          123|     let

       error: evaluation aborted with the following error message: 'Function called without required argument "hip" at /local/home/bemeurer/.cache/nixpkgs-review/pr-258328-1/nixpkgs/pkgs/applications/science/chemistry/cp2k/default.nix:41, did you mean "bip", "hop" or "hyp"?'
```
