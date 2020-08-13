From: "christianlask" <christianlask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd: AuthorizedKeysCommand permissions problem
Date: Thu, 13 Aug 2020 06:47:25 +0000
Message-ID: <94653.c673295418@nixpkgs.nixlore.dev>
In-Reply-To: <94653@nixpkgs.nixlore.dev>
References: <94653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94653#issuecomment-673295418
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I completely forgot to reply. That was rude, I am sorry about that.

Yes, in a way your reply helped. We implemented a similar workaround now. But it still is a workaround in a way, since we needed to place a executable shell wrapper into `/etc/` to make everything work.

It might make sense to update the documentation of the option `services.openssh.authorizedKeysCommand` such that users are informed about the fact that the `authorizedKeysCommand` cannot reside in the `/nix/store/...` (if `multi-user` is enabled) due to permission checks the SSHd does on that command. Or am I mistaken?
