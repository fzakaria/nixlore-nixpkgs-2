From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools: move everything to the top level
Date: Thu, 14 Jan 2021 21:19:51 +0000
Message-ID: <109396.rc557705733@nixpkgs.nixlore.dev>
In-Reply-To: <109396.rc557674445@nixpkgs.nixlore.dev>
References: <109396@nixpkgs.nixlore.dev> <109396.rc557674445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109396#discussion_r557705733
X-GitHub-Login: cole-h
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

No, you're right. It being an alias means it's not possible to use it inside Nixpkgs, but what does it really matter if people are using it in their own personal configs?
