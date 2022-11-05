From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: support dbus-broker
Date: Sat, 05 Nov 2022 19:43:52 +0000
Message-ID: <122547.c1304620638@nixpkgs.nixlore.dev>
In-Reply-To: <122547@nixpkgs.nixlore.dev>
References: <122547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122547#issuecomment-1304620638
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But its not `systemd` that handles restarting / reloading in this case, but `switch-to-configuration.pl`. As I understand it, it looks for `X-ReloadIfChanged` and if that is set on the unit reloads it instead of restarting. Now if that is set on the alias unit instead of the unit proper, it will erroneously restart it.
