From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.lomiri-url-dispatcher: init at 0.1.3
Date: Tue, 19 Dec 2023 11:47:39 +0000
Message-ID: <259377.rc1431300735@nixpkgs.nixlore.dev>
In-Reply-To: <259377.rc1430739014@nixpkgs.nixlore.dev>
References: <259377@nixpkgs.nixlore.dev> <259377.rc1430739014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259377#discussion_r1431300735
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix b/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath [ sqlite ]}
> +
> +    # Move from qmlscene call in desktop file to easier-to-wrap script
> +    guiScript=$out/bin/lomiri-url-dispatcher-gui
> +    guiExec=$(grep 'Exec=' $out/share/applications/lomiri-url-dispatcher-gui.desktop | cut -d'=' -f2-)
> +
> +    cat <<EOF >$guiScript
> +    #!/bin/sh

`/bin/sh` is one of the few paths we actually have, so I didn't think it be an issue. But if you think a reference to an in-store path is better, then can do.

As for the choice of in-store shell path, I think `runtimeShell` would be better?
