From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup, lvm2, systemd: Break cyclic dependency at a different point
Date: Fri, 04 Sep 2020 12:33:47 +0000
Message-ID: <97008.c687114967@nixpkgs.nixlore.dev>
In-Reply-To: <97008@nixpkgs.nixlore.dev>
References: <97008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97008#issuecomment-687114967
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm ok to merge.

@vcunat  I personally don't see how splitting up systemd in  libudev and not libudev solves the core problem. We'd still have to have two udevs (one with and one without cryptsetup). It's just that the closure size is potentially a bit smaller, but it doesn't solve the actual cycle as far as I can see?
