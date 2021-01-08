From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs-cluster: Remove go1.14 pinning.
Date: Fri, 08 Jan 2021 23:38:25 +0000
Message-ID: <107941.c757049540@nixpkgs.nixlore.dev>
In-Reply-To: <107941@nixpkgs.nixlore.dev>
References: <107941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107941#issuecomment-757049540
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bqv - can you include what's failing? Testing this on my machine it's working on head.
```
~/nixpkgs % git show HEAD                                                                                                                                               ~/nixpkgs 
commit 9ff1aa8d2ce70fa2c4417eab055d182623f98429 (HEAD -> master, origin/master, origin/HEAD)                                                                                                   
Merge: 964c419bc0e 952df7049b4                                                                                                                                                                 
Author: Pavol Rusnak <pavol@rusnak.io>                                                                                                                                                         
Date:   Sat Jan 9 00:25:55 2021 +0100                                                                                                                                                          
                                                                                                                                                                                               
    Merge pull request #106888 from NomisIV/master                                                                                                                                             
     
    blender: add option for OptiX

 ~/nixpkgs % nix-build default.nix -A ipfs                                                                                                                               ~/nixpkgs
/nix/store/acsvh9rkv21xsbhb00bmy14gf15vg1sr-ipfs-0.7.0
 ~/nixpkgs % $(nix-build default.nix -A ipfs)/bin/ipfs --help | head                                                                                                     ~/nixpkgs
USAGE
  ipfs  - Global p2p merkle-dag filesystem.

SYNOPSIS
  ipfs [--config=<config> | -c] [--debug | -D] [--help] [-h] [--api=<api>] [--offline] [--cid-base=<base>] [--upgrade-cidv0-in-output] [--encoding=<encoding> | --enc] [--timeout=<timeout>] <command> ...

OPTIONS

  -c, --config               string - Path to the configuration file to use.
  -D, --debug                bool   - Operate in debug mode.
~/nixpkgs % echo $?                                                                                                                                                     ~/nixpkgs
0
```
