From: "aameen-tulip" <aameen-tulip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-fhs run from nix develop cannot launch terminal or extensions with binaries
Date: Tue, 26 Apr 2022 23:51:28 +0000
Message-ID: <169464.c1110355769@nixpkgs.nixlore.dev>
In-Reply-To: <169464@nixpkgs.nixlore.dev>
References: <169464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169464#issuecomment-1110355769
X-GitHub-Login: aameen-tulip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started having the exact same issue with code depending on `libX11.so.6`.
Initially I'll get `GLIBC_2.34 no found (required by ...-libX11-1.7.2/lib/libX11.so.6`.
Then if I add `pkgs.glibc` to the environment ( v2.34 ), I get a crash during resolution exactly like yours: `undefined symbol: __nptl_change_stack_perm`. From what I could tell in the `glibc` sources this is a system call, I only saw it mentioned in `glibc` 2.35, but I didn't dig to find out if it was "new in 2.35"; if that's the case symbol versioning in `glibc` itself really dropped the ball.

Still, I'm not sure how `libX11.so.6` would depend on `glibc-2.35` since it's not available in `nixpkgs`, and literally everything on my box was installed using `nix`.
