From: "BBBSnowball" <BBBSnowball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bison: Test failures while building with qemu-binfmt (e.g. armv7l-linux)
Date: Sat, 15 Jan 2022 21:40:43 +0000
Message-ID: <154308.c1013758277@nixpkgs.nixlore.dev>
In-Reply-To: <154308@nixpkgs.nixlore.dev>
References: <154308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154308#issuecomment-1013758277
X-GitHub-Login: BBBSnowball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hah, wait, I can test it!

```
[root@hetzner-temp:/etc/nixos/nixcfg/hosts/hetzner-temp]# nix flake lock --update-input nixpkgs                                                                                                         
warning: Git tree '/etc/nixos/nixcfg' is dirty                                                                                                                                                          
warning: updating lock file '/etc/nixos/nixcfg/hosts/hetzner-temp/flake.lock':                      
• Updated input 'nixpkgs':                                                                                                                                                                              
    'github:NixOS/nixpkgs/e67c94a1adbb5cf8a0448bc9c434589b2dd293c2' (2022-01-05)                                                                                                                        
  → 'github:NixOS/nixpkgs/30a16ccb0828144a3f456f4e530004ac72078fef' (2022-01-15)                                                                                                                        
warning: Git tree '/etc/nixos/nixcfg' is dirty                                                                                                                                                          
                                                                                                                                                                                                        
[root@hetzner-temp:/etc/nixos/nixcfg/hosts/hetzner-temp]# nixos-rebuild --flake . test
...
[root@hetzner-temp:/etc/nixos/nixcfg/hosts/hetzner-temp]# PATH=/nix/store/9vw0przkg1ggnwmcri31554l254pyg6d-bison-3.8.2/bin/:$PATH bison
bison: missing operand
Try 'bison --help' for more information.

[root@hetzner-temp:/etc/nixos/nixcfg/hosts/hetzner-temp]# file /nix/store/9vw0przkg1ggnwmcri31554l254pyg6d-bison-3.8.2/bin/bison 
/nix/store/9vw0przkg1ggnwmcri31554l254pyg6d-bison-3.8.2/bin/bison: ELF 32-bit LSB executable, ARM, EABI5 version 1 (SYSV), dynamically linked, interpreter /nix/store/winzj9hgq71zvqqff6al15ar5c7g8pxb-bootstrap-stage0-glibc-bootstrap/lib/ld-linux-armhf.so.3, for GNU/Linux 2.6.32, not stripped

...
[user@hetzner-temp:~/nixpkgs]$ nix-build . -A bash --argstr system armv7l-linux
...
696 tests were successful.                                                                                                                                                                              
80 tests were skipped.                                                                                                                                                                                  make[1]: Leaving directory '/build/bison-3.8.2'
...
checking for references to /build/ in /nix/store/yviz5m4q5dw47yr43kadr5dws7zhdg1k-bash-5.1-p12-info...
/nix/store/2zpscdxjqg1sax2l38zxg2phi6as5gvs-bash-5.1-p12

[user@hetzner-temp:~/nixpkgs]$ echo $?
0
```

-> Success!
(Edit: Build is done, now.)
