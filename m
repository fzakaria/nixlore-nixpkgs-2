From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: add filesystem helpers
Date: Mon, 02 Oct 2023 16:55:01 +0000
Message-ID: <258487.c1743396107@nixpkgs.nixlore.dev>
In-Reply-To: <258487@nixpkgs.nixlore.dev>
References: <258487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258487#issuecomment-1743396107
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can also try to fix https://github.com/NixOS/nixpkgs/issues/96928
I also get this issue, and it seems there are 2 problems with the current code:
- `postInstall` adds `fuse` but `rclone` actually needs `fusemount3` which is in `fuse3`
- and anyway, it needs it with the `suid` bit, so it actually needs a PATH to `/run/wrappers/bin`

Am I missing something?
