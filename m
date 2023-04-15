From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Sat, 15 Apr 2023 04:16:43 +0000
Message-ID: <226218.rc1167370744@nixpkgs.nixlore.dev>
In-Reply-To: <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1167370744
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -1,14 +1,82 @@
> [...]
> +]
> +, libX11
> +, libXft
> +, cairo
> +# List of external tools to create, this default list includes all default
> +# tools, as recorded on release 3.9.3. mlterm-menu and mlconfig depend on
> +# enabling gnome.at-spi2-core and configuring ~/.mlterm/key correctly.
> +, toolsChoices ? [

Add `assert`  guard code for this lists. (use cmake expression as an example)
