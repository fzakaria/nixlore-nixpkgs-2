From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Fixes for account creation and remove tmpfiles usage
Date: Tue, 29 Dec 2020 14:17:25 +0000
Message-ID: <106857.c752091856@nixpkgs.nixlore.dev>
In-Reply-To: <106857@nixpkgs.nixlore.dev>
References: <106857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106857#issuecomment-752091856
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't read this in detail, but I wonder if using a systemd target is the right thing. Starting a target twice will not start the dependent services twice if I understand correctly.

It will  if the service is down. Systemd will "approach" units. If you `systemctl start` a unit it will enqueue a start job for the unit in question and all its `Wants=`; even if the unit is already running.    if you do `systemctl start multi-user.target` it will enqueue start jobs for all the units that have `WantedBy=multi-user.target`

Try stopping for example `nscd.service` and then do `systemctl start multi-user.target`. It will start the service again
