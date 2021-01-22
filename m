From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Extend zabbix-server module to initialize remote databases
Date: Fri, 22 Jan 2021 01:18:53 +0000
Message-ID: <109654.c765048531@nixpkgs.nixlore.dev>
In-Reply-To: <109654@nixpkgs.nixlore.dev>
References: <109654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109654#issuecomment-765048531
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tewfik-ghariani what you have explained should be possible. If you want to paste your unit, and the dependencies you have added to the `zabbix-server.service` I could take a look and see if I catch anything...

A database almost by very definition is mutable state. NixOS cannot properly manage state and usually tries to avoid this. There are a few modules which have a `database.createLocally` option, but this is mostly a compromise so users can merely type `services.zabbix.enable = true;`, `nixos-rebuild switch`, end up with a working `Zabbix` install, and then brag to their friends how powerful NixOS is :laughing:
