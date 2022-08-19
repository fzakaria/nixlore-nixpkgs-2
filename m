From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: init at 0.8.9
Date: Fri, 19 Aug 2022 06:46:51 +0000
Message-ID: <186669.c1220313480@nixpkgs.nixlore.dev>
In-Reply-To: <186669@nixpkgs.nixlore.dev>
References: <186669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186669#issuecomment-1220313480
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the module needs meta.doc.

It makes sense when it's a complex module with a lot of settings, but for a single `enable` option it's redundant.

> Also, I think there can be another option enableUi to also install and setup the UI package.

I disagree. It's an optional desktop application which can be installed without extra module option, unlike netbird systemd unit.

> BTW, what is the easiest way to test a module PR without messing too much with existing system config?

You'll have to add `services.netbird.enable = true;` to your `configuration.nix` and run `sudo nixos-rebuild switch -I /path/to/nixpkgs/with/netbird`.
