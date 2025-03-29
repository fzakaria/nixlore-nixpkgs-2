From: "bestlem" <bestlem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs wrapper loads autoloads redundantly
Date: Sat, 29 Mar 2025 12:17:03 +0000
Message-ID: <181175.c2763338044@nixpkgs.nixlore.dev>
In-Reply-To: <181175@nixpkgs.nixlore.dev>
References: <181175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181175#issuecomment-2763338044
X-GitHub-Login: bestlem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any progress on this.

If I don't use emacs package manager then you should turn it off by (setq package-enable-at-startup nil)

But then I got the autoload errors as @ParetoOptimalDev says - I get them on treemacs and lsp - which autoload thinmgs not from the main <package>.el file.

I had package-enable-at-startup but it was loading stuff and gave an error on another package.

The originbal comment at the top of this issue by @ttuegel is correct but the issue is that emacs should not be loading packages by package.el if you are using nix to load packages.

I must admit if I had seen this issue earlier I would not be using nix as straight.el and elpaca deal with this correctly.

I think this means that your emacs config is not reproduceable as doesn't it  now depend what is in elpa etc and not just what is in nix.

The prelude code in https://github.com/NixOS/nixpkgs/pull/168954#issuecomment-1464807908 does seem to partially fix this - it does the autoloads and not so many errors as having package.el enabled but I still have an error in the loading but I suspect that that is an error in the package.
