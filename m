From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A question on systemd IPAccounting=yes & IPAddressDeny=any
Date: Wed, 22 Dec 2021 16:39:03 +0000
Message-ID: <151770.c999714135@nixpkgs.nixlore.dev>
In-Reply-To: <151770@nixpkgs.nixlore.dev>
References: <151770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151770#issuecomment-999714135
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's correct. I wonder if zombie's might fail us in this case.

https://coderedirect.com/questions/181762/process-re-parenting-controlling-who-is-the-new-parent
https://github.com/opencontainers/runc/issues/971

The use-cases described are as follows. The parent process dies, becomes a zombie and children are owned by init. If I am right, fork()'d children are also applied seccomp by systemd therefore this case is not applicable here, right?

Also on subreaper:
https://unix.stackexchange.com/questions/250153/what-is-a-subreaper-process
