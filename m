From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Wed, 03 Jan 2024 13:31:54 +0000
Message-ID: <248547.c1875377331@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1875377331
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been thinking back to this and to the comments about DT_RPATH from the other thread, and I can't help but think that "`DT_RUNPATH` with a higher priority" is the right solution.

I think it's not unfair to say that the experience of using nixpkgs' graphics software in FHS environments is very much unsatisfactory. Software being broken unless used with complex ad hoc wrappers is unsatisfactory. Software breaking because other distributions abuse `LD_LIBRARY_PATH` is unsatisfactory.

There's no reason why supporting FHS distributions should be much harder than `LD_LIBRARY_PATH=/usr/lib alacritty`, and with prioritized `DT_RUNPATH` this would in fact mostly work (as long as the Nix-built program loads its libc/libstdc++ before anyone else has a chance to look them up in FHS paths)

EDIT: OTOH, we could make it `LD_FALLBACK_PATH=/usr/lib alacritty` and keep telling people not to set `LD_LIBRARY_PATH` system-wide
