From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't launch pgadmin4 on master
Date: Wed, 25 May 2022 22:09:01 +0000
Message-ID: <169322.c1137891837@nixpkgs.nixlore.dev>
In-Reply-To: <169322@nixpkgs.nixlore.dev>
References: <169322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169322#issuecomment-1137891837
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sry I didn't get straightaway that there was a service to run too.
So I had to create /var/lib/pgadmin and /var/log/pgadmin, assign them to pgadmin:pgadmin and add my current user to the pgadmin group.

To troubleshoot the numerous errors (first my password was not readable etc), I ran the systemd prescript as
`sudo -u pgadmin /nix/store/id8fxhjslmcqwbvhlaqmqwmqr1q86az5-unit-script-pgadmin-pre-start/bin/pgadmin-pre-start`

Finally when trying to run pgadmin4 as my user, it failed to read /etc/pgadmin/config_system.py because its permissions are 0600 so I had to run `sudo -u pgadmin pgadmin4`. To sum up, I was looking for a desktop program to see my postgres database but ended up with a really strange software. Thanks for the help. I will play with it but I think I may just try to bump dbeaver to see if it fixes crashes.
