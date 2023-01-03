From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nitter: wait for online network
Date: Tue, 03 Jan 2023 23:15:32 +0000
Message-ID: <208924.c1370320328@nixpkgs.nixlore.dev>
In-Reply-To: <208924@nixpkgs.nixlore.dev>
References: <208924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208924#issuecomment-1370320328
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[systemd docs](https://www.freedesktop.org/software/systemd/man/systemd.special.html#network-online.target) recommend setting both `Wants=network-online.target` (or `Requires=`) and `After=network-online.target`. The `After` sets the startup order, the `Wants` adds the dependency.

`Requires` will cause the unit to fail if `network-online.target` fails, `Wants` will allow it to start up if `network-online.target` fails. `Requires` also has some additional behaviour in stopping dependent units when their dependencies fail:

> this unit will be stopped (or restarted) if one of the other units is explicitly stopped (or restarted)

Worth testing what the behaviour is if the network is disconnected.
