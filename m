From: "phryneas" <phryneas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: split in multiple systemd services and harden them
Date: Sat, 19 Feb 2022 20:53:24 +0000
Message-ID: <98455.c1046100625@nixpkgs.nixlore.dev>
In-Reply-To: <98455@nixpkgs.nixlore.dev>
References: <98455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98455#issuecomment-1046100625
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @ju1m, `config.services.syncoid.service.serviceConfig.BindReadOnlyPaths = [ "/var/lib/remote_backup/.ssh" ];` was the missing puzzle piece for me to make things work - and I learned something new about systemd (and how I just can add extra things to systemd services - I didn't know I could just add stuff to `config.services.syncoid.service.serviceConfig`).

I'm going to subscribe that future PR.
