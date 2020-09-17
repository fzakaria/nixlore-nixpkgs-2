From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: package k3s-killall.sh script
Date: Thu, 17 Sep 2020 00:15:05 +0000
Message-ID: <98090.c693732437@nixpkgs.nixlore.dev>
In-Reply-To: <98090@nixpkgs.nixlore.dev>
References: <98090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98090#issuecomment-693732437
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree those are handy scripts to have around.
I think we may end up just wanting to fork em since the `systemd` related stuff won't work on nixos I think.

In a normal k3s installation, the systemd unit files are dropped in etc by `install.sh` and can be deleted / stopped reasonably.
On nixos, those systemd unit files are created / started / managed by the nixos module and nixos-rebuild, so having those scripts stop/remove them doesn't seem right.

For the other state nixos doesn't manage (the stuff in /var/lib/*, running containers, etc), having those makes sense.
