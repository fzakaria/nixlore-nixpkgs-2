From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: add filesystem helpers
Date: Mon, 02 Oct 2023 21:03:14 +0000
Message-ID: <258487.c1743761838@nixpkgs.nixlore.dev>
In-Reply-To: <258487@nixpkgs.nixlore.dev>
References: <258487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258487#issuecomment-1743761838
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried looking at that issue in the past and I could not get rclone to build with fuse 3. I think that migration is a bit more involved but If you have an idea go ahead.
> 
> > and anyway, it needs it with the suid bit, so it actually needs a PATH to /run/wrappers/bin
> 
> That is the reason the the `--suffix` flag in the `wrapProgram` call. This way, if `/run/wrappers/bin` is in the PATH, like on nixos, then it will still used first.

I `strace`d it while it was mounting as a user and even though it's been built with fuse "2", it's looking for `fusermount3` in the PATH.
And the `fusermount3` it finds needs to have the suid bit for the mount to work.

So I would recommend changing the suffixing of the PATH with "/run/wrappers/bin/" instead.

That's what I'm doing anyway.
