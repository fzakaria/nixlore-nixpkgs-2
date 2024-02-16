From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: fix load-path and native-comp-eln-load-path
Date: Fri, 16 Feb 2024 09:51:42 +0000
Message-ID: <251529.c1948067146@nixpkgs.nixlore.dev>
In-Reply-To: <251529@nixpkgs.nixlore.dev>
References: <251529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251529#issuecomment-1948067146
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not affected by this issue, but I'll paste the Discord message (dated August 30th, 2023) here for convenience since Discord requires login:

> Hi, I'm running emacs 29 on nixos (with flakes), using a simple setup.
> I'm not managing my doomdir with nixos in any way. As far as I can tell nixos is unaware of doom and doom is unaware of nixos. 
> Using `emacsWithPackages` for things that need it, such as `vterm`
> 
> Now this setup has worked well for a long time. Now suddenly after a nix flake update, which seemingly didn't even update the emacs package at all, the doom cli gives me the following error on startup (full stacktrace attached):
> 
> ```
> Error: doom-core-error ("/home/arne/.emacs.d/lisp/doom-cli.el" (file-missing "Cannot open load file" "No such file or directory" "/nix/store/c4p8maaafb78ph4xyvbw24mmmw201kfx-emacs-with-packages-29.1/share/emacs/site-lisp/site-start"))
> ```
> 
> now the emacs-with-packages directory it wants to access does exist, however, /share/emacs/site-list/site-start are not in that directory
> there are other store paths that do include site-lisp/site-start.
> 
> I believe I've traced it down to this commit: https://github.com/NixOS/nixpkgs/pull/251529/commits/d1720077df3ce1e7fd5d822097b2e4fdb622dcdd
> which is part of this PR: https://github.com/NixOS/nixpkgs/pull/251529
> 
> Essentially, doom looks for `emacs-with-packages` in the store, which used to also symlink the site files, but now it no longer does. cited reason for removal: "I see no reason to symlink this dir."
> We could say the PR was rather inconsiderate, but from what I can tell, I have no idea why doom even looks for `emacs-with-packages`, since it's not even in `load-path` when I launch `emacs -q`
> 
> My main question here is: "what mechanism makes the doom cli look in that path?" I've trawled through the source, but my elisp-fu is not quite there
