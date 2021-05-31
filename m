From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-wrapper: unset GDK_BACKEND with forceWayland
Date: Mon, 31 May 2021 07:45:35 +0000
Message-ID: <119804.c851279299@nixpkgs.nixlore.dev>
In-Reply-To: <119804@nixpkgs.nixlore.dev>
References: <119804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119804#issuecomment-851279299
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ echo $GDK_BACKEND

❯ cat .nix-profile/share/applications/slack.desktop
[Desktop Entry]
Name=Slack
StartupWMClass=Slack
Comment=Slack Desktop
GenericName=Slack Client for Linux
Exec=/nix/store/4x1mf6hn8yw0ml0cpmv8l7jnija2maib-slack-4.16.0/bin/slack %U
Icon=/nix/store/4x1mf6hn8yw0ml0cpmv8l7jnija2maib-slack-4.16.0/share/pixmaps/slack.png
Type=Application
StartupNotify=true
Categories=GNOME;GTK;Network;InstantMessaging;
MimeType=x-scheme-handler/slack;

❯ cat /nix/store/4x1mf6hn8yw0ml0cpmv8l7jnija2maib-slack-4.16.0/bin/slack
#! /nix/store/a4yw1svqqk4d8lhwinn9xp847zz9gfma-bash-4.4-p23/bin/bash -e
export XDG_DATA_DIRS='/nix/store/2bqip8j6v2hxpafpsaahfdq851i01nan-gsettings-desktop-schemas-40.0/share/gsettings-schemas/gsettings-desktop-schemas-40.0:/nix/store/fdjrhdgvhic14jg6llvm6vz2jvgnhfl6-gtk+3-3.24.27/share/gsettings-schemas/gtk+3-3.24.27'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export PATH='/nix/store/kn6kaiiyi1s64wpa0cbc6v6ik6r2h9ac-xdg-utils-unstable-2020-10-21/bin'${PATH:+':'}$PATH
exec "/nix/store/4x1mf6hn8yw0ml0cpmv8l7jnija2maib-slack-4.16.0/lib/slack/slack"  "$@"

❯ file /nix/store/4x1mf6hn8yw0ml0cpmv8l7jnija2maib-slack-4.16.0/lib/slack/slack
/nix/store/4x1mf6hn8yw0ml0cpmv8l7jnija2maib-slack-4.16.0/lib/slack/slack: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/sbbifs2ykc05inws26203h0xwcadnf0l-glibc-2.32-46/lib/ld-linux-x86-64.so.2, for GNU/Linux 3.2.0, BuildID[sha1]=50300d22dcba520f8681cbf4f8bd71ff9320371c, stripped

```
