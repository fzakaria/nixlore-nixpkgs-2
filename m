From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seahub: fix build
Date: Sun, 09 Oct 2022 16:17:08 +0000
Message-ID: <194870.c1272576296@nixpkgs.nixlore.dev>
In-Reply-To: <194870@nixpkgs.nixlore.dev>
References: <194870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194870#issuecomment-1272576296
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like the tests are flaky, anyone (@greizgh maybe) know why?

It does seem flaky. The test [sleeps for 2s](https://github.com/NixOS/nixpkgs/blob/c0972c16dcbdce1b7505751e1ce537142071bb15/nixos/tests/seafile.nix#L91) then make some assertion, I guess that under some conditions it is not enough.
I'll try an alternative (edit: https://github.com/NixOS/nixpkgs/pull/195253), meanwhile the server seems to start fine, so I guess we can merge this.
