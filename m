From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SUID sandbox helper breaks packages in Single User Installation
Date: Tue, 28 May 2024 20:59:14 +0000
Message-ID: <121694.c2136094173@nixpkgs.nixlore.dev>
In-Reply-To: <121694@nixpkgs.nixlore.dev>
References: <121694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121694#issuecomment-2136094173
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same error. See #308128.
It also affects `youtube-music`.
Also, it seems related, `ping`, which fails with `ping: Lacking privilege for icmp socket`, unless I change its permission bits.

My `kernel.unprivileged_userns_clone` flag is already set to `1`.

I'm running Ubuntu with home-manager.

In all these cases, if I set the permission bits to 4555 (with `chmod 4555 <file>`) they all work. They are initially set to `0555`.

Any suggestions on how I could work around these problems?
