From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools: move everything to the top level
Date: Thu, 14 Jan 2021 20:19:51 +0000
Message-ID: <109396.rc557674445@nixpkgs.nixlore.dev>
In-Reply-To: <109396.patch.3a2ef4bc28cc@nixpkgs.nixlore.dev>
References: <109396@nixpkgs.nixlore.dev> <109396.patch.3a2ef4bc28cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109396#discussion_r557674445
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

Should we also warn here that `gitAndTools` is deprecated, so people can begin migrating away?

```suggestion
  gitAndTools = builtins.trace "gitAndTools has been deprecated and is now an alias to the top level" (self // { # added 2021-01-14
```

or something.
