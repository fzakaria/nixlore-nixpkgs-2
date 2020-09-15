From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrony: Run as unprivileged user.
Date: Tue, 15 Sep 2020 00:05:04 +0000
Message-ID: <97718.c692381596@nixpkgs.nixlore.dev>
In-Reply-To: <97718@nixpkgs.nixlore.dev>
References: <97718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97718#issuecomment-692381596
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked on the mailing list and it looks like [the maintainer prefers that chrony is not run as a regular user by default](https://www.mail-archive.com/chrony-users@chrony.tuxfamily.org/msg02298.html). The reason is that the set of devices and permissions that crony needs depends on the configuration so it will quite easily result in a less secure setup if the distribution allows access to everything that chrony *might* need.

However due to NixOS's unique configuration system we could possibly do better. We could run chrony as an unprivileged user iff the user configures chrony only via the provided configuration options. This way we know exactly what permissions are needed. However if `extraConfig` or `extraFlags` are passed then we don't give capabilities or device access and default to running as root.

That being said this is complicated and confusing to the user so it is probably best to leave chrony running as root as it is now. However instructions could be provided how users can set this up themselves and explain the tradeoff that they are making.
