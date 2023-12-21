From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.lomiri-url-dispatcher: init at 0.1.3
Date: Thu, 21 Dec 2023 17:10:41 +0000
Message-ID: <259377.rc1434320005@nixpkgs.nixlore.dev>
In-Reply-To: <259377.patch.128551827c02@nixpkgs.nixlore.dev>
References: <259377@nixpkgs.nixlore.dev> <259377.patch.128551827c02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259377#discussion_r1434320005
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix b/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
> @@ -0,0 +1,161 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath [ sqlite ]}
> +
> +    # Move from qmlscene call in desktop file to easier-to-wrap script
> +    guiScript=$out/bin/lomiri-url-dispatcher-gui
> +    guiExec=$(grep 'Exec=' $out/share/applications/lomiri-url-dispatcher-gui.desktop | cut -d'=' -f2-)
> +
> +    cat <<EOF >$guiScript
> +    #!${runtimeShell}

It seems `bin/.lomiri-url-dispatcher-dump-wrapped` also feature the shebang `#!/bin/sh`
