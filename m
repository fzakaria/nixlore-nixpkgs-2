From: "tolbrino" <tolbrino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Evolution ews: wrap evolution and evolution data server, fix nixos module.
Date: Tue, 19 Jan 2021 09:12:34 +0000
Message-ID: <103135.c762707441@nixpkgs.nixlore.dev>
In-Reply-To: <103135@nixpkgs.nixlore.dev>
References: <103135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103135#issuecomment-762707441
X-GitHub-Login: tolbrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this PR on top of `release-20.09` and it works nicely. Here are the respective configuration options used:
```
programs.evolution.enable = true;
programs.evolution.plugins = [ pkgs.evolution-ews ];
services.gnome3.evolution-data-server.enable = true;
services.gnome3.gnome-keyring.enable = true;
programs.seahorse.enable = true;
```
The setup of the O365 account was somewhat complicated due to tenant and application ids etc, but that is part of EWS.

Thanks for the effort. Really helpful.
