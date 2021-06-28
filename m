From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swaylock pam authentication is broken on non-NixOS; pam.d file isn't respected
Date: Mon, 28 Jun 2021 16:49:21 +0000
Message-ID: <128523.c869843072@nixpkgs.nixlore.dev>
In-Reply-To: <128523@nixpkgs.nixlore.dev>
References: <128523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128523#issuecomment-869843072
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot test/fix this on non-NixOS unfortunately. Does `/etc/pam.d/login` exist and has `/etc/pam.d/swaylock` the correct owner and permissions? It should probably have the same content as `/etc/pam.d/swaylock` from the Ubuntu package (I guess just `auth include login`). Another thing that I could think of is that the `swaylock` binary might need to be in `/usr/bin/` (no idea, I've never really looked into PAM but that would make sense to me).
