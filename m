From: "solardiz" <solardiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tcb: shadow hardening
Date: Mon, 09 Jan 2023 13:49:09 +0000
Message-ID: <109457.c1375651513@nixpkgs.nixlore.dev>
In-Reply-To: <109457@nixpkgs.nixlore.dev>
References: <109457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109457#issuecomment-1375651513
X-GitHub-Login: solardiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Debug with `LD_DEBUG`

You cannot fully do that. Please note that `LD_*` environment variables are not supposed to fully work, if at all, nor to have no side-effects, when used on SUID/SGID programs. So when you enable `LD_DEBUG`, it may either be ignored or result in the binary running as non-SUID/SGID (and likely failing to work correctly for that reason). In this example, you can probably use `LD_DEBUG=all` on a copy of `passwd` that is not SUID/SGID and run the command as root, thus testing its ability to change passwords when run by root. However, you cannot really do that as non-root, thus cannot see what really happens when you're changing a non-root user's password when the command is run by the user.
