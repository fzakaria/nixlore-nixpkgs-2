From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching paths from cache.nixos.org can get 'stuck'
Date: Wed, 07 Aug 2024 03:36:03 +0000
Message-ID: <160289.c2272551149@nixpkgs.nixlore.dev>
In-Reply-To: <160289@nixpkgs.nixlore.dev>
References: <160289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160289#issuecomment-2272551149
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saw this on a system today. I *think* in this particular instance it was triggered through some odd interaction with one remote builder being unavailable; removing it from the builders list, `kill -9`'ing the stuck nix-daemon processes and restarting the daemon overall seemed to fix the issue. Kinda surprised that `systemctl stop nix-daemon.service` reported success despite there being zombie `nix-daemon` processes still running -- shouldn't systemd have been able to pick up on those through its cgroup shenanigans?
