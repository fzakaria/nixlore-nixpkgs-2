From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: Switch systemd service type to notify
Date: Fri, 20 Aug 2021 17:05:55 +0000
Message-ID: <134940.c902833078@nixpkgs.nixlore.dev>
In-Reply-To: <134940@nixpkgs.nixlore.dev>
References: <134940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134940#issuecomment-902833078
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. I'm not sure the ExecStop is better than just having systemd, tbh. Right now, the service gets a SIGTERM and if it fails to respond for long enough a SIGKILL. These signals, times between them etc can be configured the same way you can configure them for every other service that doesn't have `ExecStop=`. If `doveadm stop` were more than "send a SIGTERM and wait für 3 seconds" I'd be on board, but it isn't.

`Type = "notify";` I'm fine with though.
