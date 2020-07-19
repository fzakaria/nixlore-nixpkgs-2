From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdesu: provide a script in bin and look for daemon first in /run/wrappers/bin
Date: Sun, 19 Jul 2020 20:03:12 +0000
Message-ID: <93306.rc456949353@nixpkgs.nixlore.dev>
In-Reply-To: <93306.rc456943444@nixpkgs.nixlore.dev>
References: <93306@nixpkgs.nixlore.dev> <93306.rc456943444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93306#discussion_r456949353
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kde-cli-tools.nix b/pkgs/desktops/plasma-5/kde-cli-tools.nix
> @@ -11,4 +11,12 @@ mkDerivation {
> [...]
> +  postInstall = ''
> +    cat > $out/bin/kdesu <<EOF
> +    #! /bin/sh -e
> +    export PATH="\''${PATH}:${kinit}/bin"
> +    exec -a "\$0" $out/libexec/kf5/kdesu "\$@"
> +    EOF
> +    chmod +x $out/bin/kdesu
> +  '';

This is a test running `kdesu` in a VM under fluxbox. Running the original `kdesu` executable from `libexec` fails. But running the script this PR install under `bin` succeeds.

```
[guest@nixos:~]$ /nix/store/kxrmiw71jk2hs5qb65q18dyddjcxiwki-kde-cli-tools-5.17.5/libexec/kf5/kdesu xterm
kf5.kdbusaddons: Can not find 'kdeinit5' executable at  "/run/wrappers/bin:/home/guest/.nix-profile/bin:/etc/profiles/per-user/guest/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin" "/nix/store/kxrmiw71jk2hs5qb65q18dyddjcxiwki-kde-cli-tools-5.17.5/libexec/kf5, /nix/store/ymsw8j9876ivxirmyllflxgf0gpdx1d7-qtbase-5.12.7/bin"
"KLauncher could not be reached via D-Bus. Error when calling kdeinit_exec_wait:\nThe name org.kde.klauncher5 was not provided by any .service files\n"

[guest@nixos:~]$ /nix/store/kxrmiw71jk2hs5qb65q18dyddjcxiwki-kde-cli-tools-5.17.5/bin/kdesu xterm
Connecting to deprecated signal QDBusConnectionInterface::serviceOwnerChanged(QString,QString,QString)


```
