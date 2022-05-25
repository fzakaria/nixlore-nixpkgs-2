From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't launch pgadmin4 on master
Date: Wed, 25 May 2022 17:15:19 +0000
Message-ID: <169322.c1137581812@nixpkgs.nixlore.dev>
In-Reply-To: <169322@nixpkgs.nixlore.dev>
References: <169322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169322#issuecomment-1137581812
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Desktop Mode didn't work for me. It just disables the multi-user Mode and one cannot set a user/pw programmatically. Se the discussion around it [here](https://github.com/NixOS/nixpkgs/pull/161521#pullrequestreview-891271702).  
There is no reason (IMHO) to not use SERVER_MODE. Even for single-user usecase.

What exactly do you mean with python overrides? 

If you are on a non-nixos system and can't use the systemd service, I'd suggest creating the directories mentioned above and starting `pgadmin4`. This is how it worked for me before the systemd service got introduced. Theoretically you can override the directories `pgadmin4` uses with the config file. However, I found it easiest to just use `/var/lib/pgadmin` and `/var/log/pgadmin`
