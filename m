From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: refactor the openldap module to make it safer and more versatile
Date: Sun, 24 Oct 2021 10:34:41 +0000
Message-ID: <141240.c950299817@nixpkgs.nixlore.dev>
In-Reply-To: <141240@nixpkgs.nixlore.dev>
References: <141240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141240#issuecomment-950299817
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why this change? Generally, system configuration lives in /etc, and this seems like system configuration...

I mean the purpose of OLC (on-line configuration) is to make the configuration more like a database than a static config file so that configuration can be changed (via LDAP) without restarting the server. I think it makes sense to put the configuration *database*, which is stateful, in `/var` instead of `/etc`. While it is true that currently, the default configuration directory will always be stateless, I plan to add a third option that is somewhere between a manually managed (stateful) configuration directory and a stateless one: populate the default config directory if it is empty and no nothing otherwise. So, I think it's reasonable to treat the default configuration as stateful.
