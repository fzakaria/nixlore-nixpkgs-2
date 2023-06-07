From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-lib: discard string context for X-Restart-Triggers
Date: Wed, 07 Jun 2023 00:00:01 +0000
Message-ID: <236367.c1579618589@nixpkgs.nixlore.dev>
In-Reply-To: <236367@nixpkgs.nixlore.dev>
References: <236367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236367#issuecomment-1579618589
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I guess there's nothing *wrong* with this, I'm not sure what it's solving? In theory, if something isn't *actually* a dependency of the unit in some way, it shouldn't be in `restartTriggers`. The reason for the indirection is usually that the service actually refers to something like `/etc/foo` instead of `/nix/store/foo`. But either way, you would expect the derivation to be present?

I dunno. Again, seems *fine*; just doesn't make a lot of sense to me.
