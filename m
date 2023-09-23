From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInMkShell: init
Date: Sat, 23 Sep 2023 13:02:21 +0000
Message-ID: <256153.rc1335001803@nixpkgs.nixlore.dev>
In-Reply-To: <256153.rc1334904019@nixpkgs.nixlore.dev>
References: <256153@nixpkgs.nixlore.dev> <256153.rc1334904019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256153#discussion_r1335001803
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/mkshellwrapper.section.md b/doc/builders/special/mkshellwrapper.section.md
> @@ -0,0 +1,64 @@
> [...]
> +
> +## Attributes {#sec-pkgs-mkShellWrapper-attributes}
> +* `shell` (default: `${pkgs.bash} + "/bin/bash"`): Which shell to use as the
> + script shebang.
> +* `name` (default: `"${drv.name}-wrapper"`): Name of the derivation for the
> + script.
> +* `drv`: Result of [`mkShell`](#sec-pkgs-mkShell). Can be also only the
> + attrset of the arguments for `mkShell` or the list of the packages.

This is the reference behaviour but as most of the usecases are just passing packages in or passing the output of mkShell I think that is useful to support these usecases.

The drv name I got from the function that it's based on (`dockerTools.streamNixShellImage`).
