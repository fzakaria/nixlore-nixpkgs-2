From: "deviantsemicolon" <deviantsemicolon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: add configuration for firewalld
Date: Thu, 11 Jul 2024 06:12:12 +0000
Message-ID: <205380.c2222114066@nixpkgs.nixlore.dev>
In-Reply-To: <205380@nixpkgs.nixlore.dev>
References: <205380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205380#issuecomment-2222114066
X-GitHub-Login: deviantsemicolon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some of this was already merged, but it still needs more work. Here's the overlay I apply to get a working `firewalld`:
> 
> ```nix
>   firewalld = prev.firewalld.overrideAttrs (old: {
>     # Patch /usr/lib, and fix typo in nm-connection-editor
>     postPatch = ''
>       substituteInPlace src/firewall/config/__init__.py.in \
>         --replace "/usr/share" "$out/share" \
>         --replace "/usr/lib/" "/run/current-system/sw/lib/"
> 
>       for file in config/firewall-{applet,config}.desktop.in; do
>         substituteInPlace $file \
>           --replace "/usr/bin/" "$out/bin/"
>       done
>       substituteInPlace src/firewall-applet.in \
>         --replace "/usr/bin/nm-connection-editor" "${final.networkmanagerapplet}/bin/nm-connection-editor"
>     '';
>     # Make NM available for gobject-introspection
>     buildInputs = old.buildInputs ++ [final.networkmanager];
>     # Fix applet executable
>     nativeBuildInputs = old.nativeBuildInputs ++ [final.libsForQt5.wrapQtAppsHook];
>     dontWrapQtApps = true;
>     preFixup = old.preFixup + ''
>       makeWrapperArgs+=("''${qtWrapperArgs[@]}")
>     '';
>   });
> ```

the modules were merged? i don't see any in nixos options
