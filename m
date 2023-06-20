From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine WOW builds don't support 32-bit gstreamer
Date: Tue, 20 Jun 2023 05:51:44 +0000
Message-ID: <132352.c1598156351@nixpkgs.nixlore.dev>
In-Reply-To: <132352@nixpkgs.nixlore.dev>
References: <132352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132352#issuecomment-1598156351
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Game is Cyanotype Daydream. Sadly fresh prefix does not fix it.
What bothers me is that Wine 8.05 does not have these warnings, yet 8.10 does. Nix is supposed to be all about reproducibility, so different wine versions looking for libraries in different order in weird. Especially when they have identical wrappers (literally compared them with diff, both wines point to the same gstreamer related files in the same order, then launch `.wine` of corresponding version)
Strace logs are also similar. I took a quick look: before crash there was load of  `~/.cache/gstreamer-1.0/registry.i686.bin`, removing it didn't fix anything. There might be other environment impurities that could potentially break things.
