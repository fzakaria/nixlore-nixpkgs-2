From: "elliottslaughter" <elliottslaughter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terra: 1.0.4 -> 1.0.5
Date: Fri, 19 Aug 2022 17:13:54 +0000
Message-ID: <187065.c1220906696@nixpkgs.nixlore.dev>
In-Reply-To: <187065@nixpkgs.nixlore.dev>
References: <187065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187065#issuecomment-1220906696
X-GitHub-Login: elliottslaughter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the issue with x86_64 Darwin is a failure to find `objc/objc.h`:
```
 22/549 Test  #22: arrayt2.t ........................***Failed    0.08 sec
error: unknown argument: '-frandom-seed=969hd7vbj5'
error: unknown argument: '-frandom-seed=969hd7vbj5'
<buffer>:1:11: fatal error: 'objc/objc.h' file not found
        #include <objc/objc.h>
                 ^~~~~~~~~~~~~
compilation of included c code failed
```
https://logs.nix.ci/?key=nixos/nixpkgs.187065&attempt_id=80323ce4-4336-4783-8a15-3896babecd61

I think we're patching Terra to add Nix's C include path, and maybe we need something similar for Objective-C? I'm not really familiar enough with Nix to know how to fix this:

https://github.com/NixOS/nixpkgs/blob/d273cff6f80b87185f0fd2ac2528ed2a5759e4db/pkgs/development/compilers/terra/default.nix#L63

(And the other side of that patch: https://github.com/NixOS/nixpkgs/blob/d273cff6f80b87185f0fd2ac2528ed2a5759e4db/pkgs/development/compilers/terra/nix-cflags.patch)
