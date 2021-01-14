From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools: move everything to the top level
Date: Thu, 14 Jan 2021 21:17:24 +0000
Message-ID: <109396.rc557704459@nixpkgs.nixlore.dev>
In-Reply-To: <109396.rc557674445@nixpkgs.nixlore.dev>
References: <109396@nixpkgs.nixlore.dev> <109396.rc557674445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109396#discussion_r557704459
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -194,7 +194,15 @@ mapAliases ({
>    gdb-multitarget = gdb; # added 2017-11-13
>    gdk_pixbuf = gdk-pixbuf; # added 2019-05-22
>    gettextWithExpat = gettext; # 2016-02-19
> -  git-hub = gitAndTools.git-hub; # added 2016-04-29
> +  gitAndTools = self // { # added 2021-01-14

I thought about that, but no other aliases have warnings, and I’m not sure it really matters if people are still using gitAndTools.  I was also worried about interactions with imperative package management — would those users have to reinstall all their packages?

But I’m happy to reconsider.  What do you think?
