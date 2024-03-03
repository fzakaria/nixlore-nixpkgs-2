From: "korfuri" <korfuri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.restic systemd service does not wait for network
Date: Sun, 03 Mar 2024 22:42:28 +0000
Message-ID: <196547.c1975383732@nixpkgs.nixlore.dev>
In-Reply-To: <196547@nixpkgs.nixlore.dev>
References: <196547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196547#issuecomment-1975383732
X-GitHub-Login: korfuri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at my restic setup, the restic systemd service does wait on `network-online.target`, but that is not always enough: `network-online.target` does not guarantee that my remote backup locations are reachable.

This is problematic as the backup is by default attempted on a "daily" timer. In practice, this means "at midnight" and "on startup, if we missed the midnight run". But if the machine is never on at midnight, and backups are attempted at startup as soon as `network-online.target` is reached (and possibly before my backup repository is reachable), then backups never complete.

I am not familiar enough with systemd timers - would there be a way to express "run to completion once a day, but in case of failures, retry every hour"? And would that be a reasonable default?
