From: "sergv" <sergv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: fix activation
Date: Sun, 28 Aug 2022 13:37:10 +0000
Message-ID: <183800.c1229458720@nixpkgs.nixlore.dev>
In-Reply-To: <183800@nixpkgs.nixlore.dev>
References: <183800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183800#issuecomment-1229458720
X-GitHub-Login: sergv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing because the premise is wrong. Impermanence's approach with bind-mounting just doesn't play well with KDE. The `~/.config/Trolltech.conf` is not the only file which is going to be overwritten in-place. At least `.config/konsolerc` gets overwritten in-place by the konsole terminal emulator which files when it's bind-mounted. This seems to happen within KDE internals so it's less easy to patch.

Overall bind-mounting seems to be not so good idea for config files since some software does expect to be able to modify them by creating a temporary file and renaming it into the original one, which bind-mounting just doesn't allow.

The workaround is to use symlinks - can confirm works reasonably well for me.
