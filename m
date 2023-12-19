From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.lomiri-url-dispatcher: init at 0.1.3
Date: Tue, 19 Dec 2023 12:29:23 +0000
Message-ID: <259377.rc1431342234@nixpkgs.nixlore.dev>
In-Reply-To: <259377.rc1430739892@nixpkgs.nixlore.dev>
References: <259377@nixpkgs.nixlore.dev> <259377.rc1430739892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259377#discussion_r1431342234
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix b/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +    chmod +x $guiScript
> +    sed -i $out/share/applications/lomiri-url-dispatcher-gui.desktop -e "s@Exec=$guiExec@Exec=$guiScript@"
> +
> +    # Calls qmlscene from PATH, needs Qt plugins & QML components
> +    qtWrapperArgs+=(
> +      --prefix PATH : ${lib.makeBinPath [ qtdeclarative.dev ]}
> +    )
> +    wrapQtApp $guiScript

Tested, can't find a `sh` in `$HOST_PATH` so it leaves the shebang as `/bin/sh`.
