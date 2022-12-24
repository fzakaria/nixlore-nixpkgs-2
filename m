From: "j0lol" <j0lol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_net: 2.0.1 -> 2.2.0
Date: Sat, 24 Dec 2022 14:27:40 +0000
Message-ID: <207572.c1364537857@nixpkgs.nixlore.dev>
In-Reply-To: <207572@nixpkgs.nixlore.dev>
References: <207572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207572#issuecomment-1364537857
X-GitHub-Login: j0lol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Trying to build does this, unsure why:
> 
> ```
>  > /nix/store/frh9l9nrdysasdi2gs7i241s241ngjw2-binutils-2.39/bin/ld: cannot find /nix/store/4llb4ymwy2p7nwlq7imivwk7n2373zdq-SDL2-2.24.2/lib/libSDL2_test.a: No such file or directory
>        > collect2: error: ld returned 1 exit status
> ```

this is because by default SDL2's dontDisableStatic is false, meaning that `.la`s are made instead of `.a`s
