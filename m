From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobject-introspection: override pkg-config variables in a setup hook
Date: Wed, 13 Jul 2022 23:41:15 +0000
Message-ID: <181413.rc920595263@nixpkgs.nixlore.dev>
In-Reply-To: <181413.patch.e8ecd00e4699@nixpkgs.nixlore.dev>
References: <181413@nixpkgs.nixlore.dev> <181413.patch.e8ecd00e4699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181413#discussion_r920595263
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/wrapper.nix b/pkgs/development/libraries/gobject-introspection/wrapper.nix
> @@ -28,5 +28,20 @@ gobject-introspection-unwrapped.overrideAttrs (previousAttrs: {
>        chmod +x "$dev/bin/g-ir-compiler"
>        chmod +x "$dev/bin/g-ir-scanner"
>      )
> +  ''
> +  # when cross-compiling and using the wrapper then when a package looks up the g_ir_X
> +  # variable with pkg-config they'll get the host version which can't be run
> +  # switch the variables to use g_ir_X from path instead of an absolute path

The comment is outdated.
