From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sketchybar: 2.7.1 -> 2.11.2
Date: Fri, 06 Jan 2023 06:55:47 +0000
Message-ID: <203897.c1373212036@nixpkgs.nixlore.dev>
In-Reply-To: <203897@nixpkgs.nixlore.dev>
References: <203897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203897#issuecomment-1373212036
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Compiling on x64_64-darwin worked, @toonn can you please have a look at the aarch64-darwin one https://logs.nix.ci/?key=nixos/nixpkgs.203897&attempt_id=7325eab3-9d9f-4df0-8af3-67cca85648f7 ?
> 
> ```
>        >   - /System/Library/PrivateFrameworks/DisplayServices.framework/ -> /nix/store/9j4cdbvb1f48wvkka2vhh88m4kajawrz-apple-private-framework-DisplayServices-11.0.0/Library/Frameworks/DisplayServices.framework/
>        > Required prefix: /nix/store
>        > Check existence of resulting paths: yes
>        >
>        > The following paths did not match any rewrite rule
>        >   /usr/lib/libobjc.A.dylib
>        > libc++abi: terminating with uncaught exception of type rewrite_errors: Rewriting failed
>        > /nix/store/k9d1rvl6yl2rw5wxb01z9161d7q8q8iw-stdenv-darwin/setup: line 1419: 10366 Abort trap: 6           rewrite-tbd -p /System/Library/PrivateFrameworks/DisplayServices.framework/:$out/Library/Frameworks/DisplayServices.framework/ -r /nix/store "$tbd"
>        For full logs, run 'nix log /nix/store/db5rl5s7hzipswaihwdk03rk5j2x40iv-apple-private-framework-DisplayServices-11.0.0.drv'.
> error: 1 dependencies of derivation '/nix/store/kfck819n46zi7425gjp251dbprzrws10-sketchybar-2.11.2.drv' failed to build
> ```

The error can be fixed by adding libobjc as dependence to DisplayServices see https://github.com/NixOS/nixpkgs/pull/209260
