From: "gustavderdrache" <gustavderdrache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubernetes-helm fails to build
Date: Tue, 23 Jun 2020 20:16:08 +0000
Message-ID: <91374.c648394278@nixpkgs.nixlore.dev>
In-Reply-To: <91374@nixpkgs.nixlore.dev>
References: <91374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91374#issuecomment-648394278
X-GitHub-Login: gustavderdrache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: it looks like #89695 caused the issue. If I pin nixpkgs to 0ba7e1ae981b7290d8934701eb67b56effd46146's parent commit (7de048a9cca5ede04ee447913ed24cf60b97a5be), I can both fetch helm from the nix cache and build it locally:

```nix
let
  commit = "7de048a9cca5ede04ee447913ed24cf60b97a5be";

  archive = builtins.fetchTarball {
    name = "nixos-unstable-7de048a9cca5ede04ee447913ed24cf60b97a5be";
    url = "https://github.com/nixos/nixpkgs/archive/7de048a9cca5ede04ee447913ed24cf60b97a5be.tar.gz";
    sha256 = "1i9k1rcgq8ndkyld1jx7n1c9ar8raxzfca8bvq7a8dykgnm17z1p";
  };
in
import archive {}
```

```
$ nix-build -A kubernetes-helm --no-out-link
unpacking 'https://github.com/nixos/nixpkgs/archive/7de048a9cca5ede04ee447913ed24cf60b97a5be.tar.gz'...
/nix/store/il1b6xmnmmd7lgknys52wj3hh1qnrhhn-helm-3.2.1

$ nix-store --delete /nix/store/il1b6xmnmmd7lgknys52wj3hh1qnrhhn-helm-3.2.1

$ nix-build -A kubernetes-helm --substituters ''
these derivations will be built:                                                                                                                                                                                                               
  /nix/store/l3r1rrindq2kpsvqpkmsgdwmlrsc2k7g-helm-3.2.1.drv                                                           
building '/nix/store/l3r1rrindq2kpsvqpkmsgdwmlrsc2k7g-helm-3.2.1.drv'...                                               
unpacking sources

[snip: build output]

helm.sh/helm/v3/cmd/helm                                                                                               
installing                                                                                                             
post-installation fixup                                                                                                
shrinking RPATHs of ELF executables and libraries in /nix/store/il1b6xmnmmd7lgknys52wj3hh1qnrhhn-helm-3.2.1                                                                                                                                    
shrinking /nix/store/il1b6xmnmmd7lgknys52wj3hh1qnrhhn-helm-3.2.1/bin/helm                                              
strip is /nix/store/0x8pbk0578knfpxf9gbl0lhmpynh2947-binutils-2.31.1/bin/strip                                         
stripping (with command strip and flags -S) in /nix/store/il1b6xmnmmd7lgknys52wj3hh1qnrhhn-helm-3.2.1/bin                                                                                                                                      
patching script interpreter paths in /nix/store/il1b6xmnmmd7lgknys52wj3hh1qnrhhn-helm-3.2.1                                                                                                                                                    
checking for references to /build/ in /nix/store/il1b6xmnmmd7lgknys52wj3hh1qnrhhn-helm-3.2.1...                                                                                                                                                
/nix/store/il1b6xmnmmd7lgknys52wj3hh1qnrhhn-helm-3.2.1
```
