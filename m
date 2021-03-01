From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poke: init at 1.0
Date: Mon, 01 Mar 2021 18:56:15 +0000
Message-ID: <114523.rc584969701@nixpkgs.nixlore.dev>
In-Reply-To: <114523.rc584448280@nixpkgs.nixlore.dev>
References: <114523@nixpkgs.nixlore.dev> <114523.rc584448280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114523#discussion_r584969701
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    texinfo
> +  ] ++ lib.optional guiSupport makeWrapper;
> +
> +  buildInputs = [ boehmgc readline ]
> +  ++ lib.optional guiSupport tk
> +  ++ lib.optional miSupport json_c
> +  ++ lib.optional nbdSupport nbd
> +  ++ lib.optional textStylingSupport gettext

Yep, gettext contains libtextstyle:
```shell
> nix-build '<nixpkgs>' -A gettext
/nix/store/yn0mz3d30ryx5ids1lf3c4jxgi7r2rci-gettext-0.21

> file /nix/store/yn0mz3d30ryx5ids1lf3c4jxgi7r2rci-gettext-0.21/lib/libtextstyle.so.0.1.1
/nix/store/yn0mz3d30ryx5ids1lf3c4jxgi7r2rci-gettext-0.21/lib/libtextstyle.so.0.1.1: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, not stripped
```
```shell
> nix-build -A poke
...
checking for libtextstyle... yes
checking how to link with libtextstyle... -ltextstyle
...
```
I found it was contained in gettext through `nix-locate`.
