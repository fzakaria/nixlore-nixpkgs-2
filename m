From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gitea: requires database"
Date: Tue, 13 Jun 2023 12:30:14 +0000
Message-ID: <237544.c1589210926@nixpkgs.nixlore.dev>
In-Reply-To: <237544@nixpkgs.nixlore.dev>
References: <237544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237544#issuecomment-1589210926
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I just looked at your original pr again and `requires` was not a fix for what you want to achieve either.

> From memory, requires will wait until the required service is fully started while after just makes sure the service is started after.

If this was the only reason for adding it then I can relieve you that `after` is already doing this. From the documentation:

> … while Before= ensures that the configured unit is started before the listed unit begins starting up, After= ensures the opposite, that the listed unit is fully started up before the configured unit is started.

https://www.freedesktop.org/software/systemd/man/systemd.unit.html#Before=

In case gitea was started before PostgreSQL was accepting connections, then this is another problem. Systemd does not know when a service is fully started and ready by default. For this to function the service must be communicating with systemd’s watchdog and tell it explicitly that it is ready or socket activation can be used to accept premature connections.
