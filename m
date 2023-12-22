From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.lomiri-url-dispatcher: init at 0.1.3
Date: Fri, 22 Dec 2023 20:12:42 +0000
Message-ID: <259377.rc1435327276@nixpkgs.nixlore.dev>
In-Reply-To: <259377.rc1434319227@nixpkgs.nixlore.dev>
References: <259377@nixpkgs.nixlore.dev> <259377.rc1434319227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259377#discussion_r1435327276
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix b/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
> @@ -0,0 +1,161 @@
> [...]
> +    guiExec=$(grep 'Exec=' $out/share/applications/lomiri-url-dispatcher-gui.desktop | cut -d'=' -f2-)
> +
> +    cat <<EOF >$guiScript
> +    #!${runtimeShell}
> +    $guiExec
> +    EOF
> +    chmod +x $guiScript
> +    substituteInPlace $out/share/applications/lomiri-url-dispatcher-gui.desktop \

> Or are they copied over once, and never again?

To my understanding, at the time they are selected ot run on startup in e.g. Gnome Tweaks

> Should it rather go to share/icons/hicolor/scalable/apps then?

:+1:

> Where should we move/link those graphics?

Going by [this search](https://github.com/search?type=code&q=X-Lomiri-Splash-Image%3D) it seems possible to make the splash relative, but to _what_ I do not know. Perhaps 
Critically `Exec` and `Icon` should not refer to the store, but whether `X-Lomiri-Splash-Image` is affected the same way as `Icon` i can't say. If the startup applications never display a splash, then it might be okay. An option is to await and see if it becomes a problem.
