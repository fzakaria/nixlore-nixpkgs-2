From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: assorted build cleanups
Date: Fri, 19 Aug 2022 21:52:13 +0000
Message-ID: <187252.rc950577135@nixpkgs.nixlore.dev>
In-Reply-To: <187252.patch.5f45f2506d19@nixpkgs.nixlore.dev>
References: <187252@nixpkgs.nixlore.dev> <187252.patch.5f45f2506d19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187252#discussion_r950577135
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -185,18 +178,69 @@ let
> [...]
> +        # $3: System.map - path to System.map file, seemingly hardcoded everywhere
> +        # $4: $INSTALL_PATH - path to the destination directory as specified in installFlags
> +        #
> +        # $2 is exactly what we want, so hijack the script and use the knowledge given to it
> +        # by the makefile overlords for our own nefarious ends.
> +        #
> +        # Note that the makefiles specifically look in ~/bin/installkernel, and
> +        # writeShellScriptBin writes the script to <store path>/bin/installkernel,

Now this is a good comment! I appreciate you writing it.
