From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobject-introspection: override pkg-config variables in a setup hook
Date: Thu, 14 Jul 2022 04:15:38 +0000
Message-ID: <181413.rc920734864@nixpkgs.nixlore.dev>
In-Reply-To: <181413.patch.e8ecd00e4699@nixpkgs.nixlore.dev>
References: <181413@nixpkgs.nixlore.dev> <181413.patch.e8ecd00e4699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181413#discussion_r920734864
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/wrapper.nix b/pkgs/development/libraries/gobject-introspection/wrapper.nix
> @@ -28,5 +28,22 @@ gobject-introspection-unwrapped.overrideAttrs (previousAttrs: {
> [...]
>        chmod +x "$dev/bin/g-ir-scanner"
>      )
> +  ''
> +  # when cross-compiling and using the wrapper then when a package looks up the g_ir_X
> +  # variable with pkg-config they'll get the host version which can't be run
> +  # override the variable to use the absolute path to g_ir_X in PATH which can be run
> +  + ''
> +    cat >> $dev/nix-support/setup-hook <<-'EOF'

changing `EOF` to `'EOF'` fixed the issue with librsvg, it was replacing the type -p g-ir-scanner during the cat which would be empty
