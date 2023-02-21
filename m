From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: 252.5 -> 253
Date: Tue, 21 Feb 2023 12:37:12 +0000
Message-ID: <216826.c1438409899@nixpkgs.nixlore.dev>
In-Reply-To: <216826@nixpkgs.nixlore.dev>
References: <216826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216826#issuecomment-1438409899
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd personally go with an activation script snippet rather than touching https://switch-to-configuration.pl
The main upshot is that a lot more people actually understand the shell language (compared to Perl) and it doesn't introduce yet another oddity into a script that handles tons of edge cases.
We already have a `systemd-timesyncd-migration` snippet there so adding another one should be no issue. I checked and the snippets get executed **before** systemd is restarted. This is probably wrong. So you can just write a unit name to `/run/nixos/restart-list` and https://switch-to-configuration.pl will restart the unit along the other ones.

You can get the old systemd version from `/run/current-system` (if it exists) and the new one from `$systemConfig`.
