From: "MordragT" <MordragT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: c++ not working in mkShell with spaces in paths
Date: Sat, 01 Apr 2023 11:10:37 +0000
Message-ID: <177952.c1492940477@nixpkgs.nixlore.dev>
In-Reply-To: <177952@nixpkgs.nixlore.dev>
References: <177952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177952#issuecomment-1492940477
X-GitHub-Login: MordragT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure thing, thank you.
So here is the repo https://github.com/MordragT/nix-ld-flags 
When I try to build the project with `nix build` an error message shows,
which pretty much explains why it isn't working:

```
error: store path 'pbb8kcjyaw50p10pdpi0y550wfwj45xg-Mathematische Algorithmen' contains illegal character ' '
```

I don't know why in my other repository this is working, I will have to investigate that.
But `nix develop` is working flawlessly.
When trying to build the project with `cargo build` the linking fails, as the ' ' is used for separation:

```
/nix/store/8qm6sjqa09a03glzmafprpp69k74l4lm-binutils-2.40/bin/ld: cannot find Systems: No such file or directory
          /nix/store/8qm6sjqa09a03glzmafprpp69k74l4lm-binutils-2.40/bin/ld: cannot find Engineering/Mathematische: No such file or directory
          /nix/store/8qm6sjqa09a03glzmafprpp69k74l4lm-binutils-2.40/bin/ld: cannot find Algorithmen/outputs/out/lib64: No such file or directory
          /nix/store/8qm6sjqa09a03glzmafprpp69k74l4lm-binutils-2.40/bin/ld: cannot find Systems: No such file or directory
          /nix/store/8qm6sjqa09a03glzmafprpp69k74l4lm-binutils-2.40/bin/ld: cannot find Engineering/Mathematische: No such file or directory
          /nix/store/8qm6sjqa09a03glzmafprpp69k74l4lm-binutils-2.40/bin/ld: cannot find Algorithmen/outputs/out/lib: No such file or directory
```
