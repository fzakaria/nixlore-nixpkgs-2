From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 42: gnome-online-accounts fails to load any webkit view after upgrade
Date: Mon, 18 Apr 2022 14:00:29 +0000
Message-ID: <169201.c1101430728@nixpkgs.nixlore.dev>
In-Reply-To: <169201@nixpkgs.nixlore.dev>
References: <169201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169201#issuecomment-1101430728
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try running `env G_MESSAGES_DEBUG=all WEBKIT_DEBUG="all" $(dirname $(dirname $(readlink -f $(type -p gnome-control-center))))/libexec/gnome-control-center-goa-helper create-account google wayland:0` and pasting the contents of the console output and also the file produced by `journalctl WEBKIT_SUBSYSTEM=WebKitGTK > webkit.log`?
