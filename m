From: "matleborgne" <matleborgne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: "coreutils" options not recognized for "du" and "ls" --block-size command
Date: Fri, 16 Jun 2023 15:15:13 +0000
Message-ID: <237975.c1594856367@nixpkgs.nixlore.dev>
In-Reply-To: <237975@nixpkgs.nixlore.dev>
References: <237975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237975#issuecomment-1594856367
X-GitHub-Login: matleborgne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, you were right : when I remove `busybox` from my `environment.systemPackages`, the command works correctly.

So it would be a conflict between `busybox` and `coreutils` ?

I don't understand NixOS so deeply, so I can't say why `busybox` has priority over `coreutils` when calling `du` in standard shell.
But I understand `coreutils` takes the priority when calling `nix-shell -p busybox --run "du -BMB"`, because of the stdenv.

But ok, I could say the problem is solved.
Thank you !
