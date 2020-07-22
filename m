From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: hash ssh_known_hosts file
Date: Wed, 22 Jul 2020 18:51:22 +0000
Message-ID: <93542.c662625245@nixpkgs.nixlore.dev>
In-Reply-To: <93542@nixpkgs.nixlore.dev>
References: <93542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93542#issuecomment-662625245
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally don't have much for or against. I'd turn this off on my dev machine, and don't rely on TOFU host-to-host SSH for production use, since I use host certificates signed by an SSH CA, which effectively hashes the host information.

It's worth taking into account that the tab-completion for SSH hosts also relies on `known_hosts`, and some people may depend on that.

Do we have any feelings re: turning `HashKnownHosts` on in the global `ssh_config`? Do we want to make any of this configurable? We _could_ have a single `HashKnownHosts` toggle that turns both of these on, default-enabled.
