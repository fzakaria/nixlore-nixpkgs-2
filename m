From: "georgefst" <georgefst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `systemctl --user` is broken in tests
Date: Sun, 26 Feb 2023 15:24:24 +0000
Message-ID: <183629.c1445388262@nixpkgs.nixlore.dev>
In-Reply-To: <183629@nixpkgs.nixlore.dev>
References: <183629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183629#issuecomment-1445388262
X-GitHub-Login: georgefst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I spoke slightly too soon. This didn't do quite what I expected.

In particular, multiple instances (up to 46!) of some services are started at boot. This is presumably since `config.users.users` has 47 members, including `avahi`, `dhcpcd`, `root`, `sshd`, `systemd-coredump`, and `nixbld1` all the way up to `nixbld32`.

Then again, to be fair, there's nothing in the specification of these user units that says they should only run for one particular user (and I wouldn't even know _how_ to do this without https://github.com/NixOS/nixpkgs/issues/26128), so maybe my whole approach is just misguided, and if I want only one copy of each service I should just run them as root. Anyway, I'm now only enabling lingering for a single user, and everything seems to be fine.
