From: "ammesonb" <ammesonb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gogs configuration parameters invalid
Date: Mon, 21 Aug 2023 14:08:18 +0000
Message-ID: <237951.c1686405714@nixpkgs.nixlore.dev>
In-Reply-To: <237951@nixpkgs.nixlore.dev>
References: <237951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237951#issuecomment-1686405714
X-GitHub-Login: ammesonb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am experiencing the same error, and I believe in my case it is due to the `DB_TYPE` configuration being set in `app.ini` on [this line](https://github.com/NixOS/nixpkgs/blob/23.05/nixos/modules/services/misc/gogs.nix#L14) which has been renamed to `TYPE` (documented in the [v13 release changes](https://github.com/gogs/gogs/releases/tag/v0.13.0), see `Removed` section, 3 lines from the bottom)

It appears the master branch has this change already implemented ([PR #245233](https://github.com/NixOS/nixpkgs/commit/b34a51f5a7ec2b7f57ed291fee7852f03634a409)), but it does not seem to have been backported to the 23.05 channel.
