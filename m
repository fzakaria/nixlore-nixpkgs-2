From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: add filesystem helpers
Date: Mon, 02 Oct 2023 18:29:42 +0000
Message-ID: <258487.c1743535370@nixpkgs.nixlore.dev>
In-Reply-To: <258487@nixpkgs.nixlore.dev>
References: <258487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258487#issuecomment-1743535370
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried looking at that issue in the past and I could not get rclone to build with fuse 3. I think that migration is a bit more involved but If you have an idea go ahead.

> and anyway, it needs it with the suid bit, so it actually needs a PATH to /run/wrappers/bin

That is the reason the the `--suffix` flag in the `wrapProgram` call. This way, if `/run/wrappers/bin` is in the PATH, like on nixos, then it will still used first.
