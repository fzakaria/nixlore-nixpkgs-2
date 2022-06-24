From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xnotify: init at unstable-2022-02-18
Date: Fri, 24 Jun 2022 14:40:45 +0000
Message-ID: <178814.rc906132063@nixpkgs.nixlore.dev>
In-Reply-To: <178814.patch.5582379b29c9@nixpkgs.nixlore.dev>
References: <178814@nixpkgs.nixlore.dev> <178814.patch.5582379b29c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178814#discussion_r906132063
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xnotify/default.nix b/pkgs/tools/X11/xnotify/default.nix
> @@ -0,0 +1,55 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, writeText
> +, fontconfig
> +, imlib2
> +, xorg
> +, conf ? null

```suggestion
```
According to the [documentation](https://github.com/phillbush/xnotify/tree/master#installation), the program can be configured at runtime.

If someone needs to modify the source files, it might make more sense for them to just override the postPatch phase which would give them more freedom (eg just change one or two lines without having to have a copy of the entire config)
