From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets: fix pygobject issues
Date: Sat, 06 Aug 2022 05:10:38 +0000
Message-ID: <184871.rc939484874@nixpkgs.nixlore.dev>
In-Reply-To: <184871.patch.bd0a5ce380fe@nixpkgs.nixlore.dev>
References: <184871@nixpkgs.nixlore.dev> <184871.patch.bd0a5ce380fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184871#discussion_r939484874
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -23,6 +23,10 @@
>  , version
>  , pluginOverrides ? { }
>  , disableAllPlugins ? false
> +
> +  # tests
> +, runCommand
> +, pkgs

This increases evaluation time without need. I think this should work:

```suggestion
, beet
```
