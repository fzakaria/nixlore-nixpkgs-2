From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mautrix-telegram: doc update and cleanup
Date: Wed, 21 Dec 2022 20:50:38 +0000
Message-ID: <201560.c1362077290@nixpkgs.nixlore.dev>
In-Reply-To: <201560@nixpkgs.nixlore.dev>
References: <201560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201560#issuecomment-1362077290
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This did not work for me at all, see https://github.com/mautrix/telegram/issues/584#issuecomment-1362065846.
Can anyone reproduce the issue?
I put `MAUTRIX_TELEGRAM_BRIDGE_LOGIN_SHARED_SECRET_MAP='json::{"mydomain.com":"mysecret"}'` into the file specified with `environmentFile` and removed the obsolete config file at `/var/lib/mautrix-telegram/config.json`.
After patching `mautrix` with my patch in the linked issue, it seems to work. I wasted several hours trying to create an overlay for `mautrix` because `pkgs/servers/mautrix-telegram/default.nix` also has a python override.
