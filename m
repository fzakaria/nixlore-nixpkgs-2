From: "tewfik-ghariani" <tewfik-ghariani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Extend zabbix-server module to initialize remote databases
Date: Mon, 18 Jan 2021 10:00:26 +0000
Message-ID: <109654.c762134112@nixpkgs.nixlore.dev>
In-Reply-To: <109654@nixpkgs.nixlore.dev>
References: <109654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109654#issuecomment-762134112
X-GitHub-Login: tewfik-ghariani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Mainly dependencies issues. Not sure what would be the perfect combination but the purpose is to create a "oneshot" systemd unit which is **wantedBy** the _zabbix-server_ unit.

To have it working, we must also add the **wants** relationship for the _zabbix-server_ unit

What it ends up doing is restarting the 'zabbix-server' again and again trying to access the _users_ table in the database while restarting the "init-db" alongside

Out of curiosity, why don't you think changing the **preStart** attribute is the right thing to do?
