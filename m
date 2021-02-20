From: "debarshiray" <debarshiray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Toolbox
Date: Sat, 20 Feb 2021 08:58:35 +0000
Message-ID: <96115.c782590756@nixpkgs.nixlore.dev>
In-Reply-To: <96115@nixpkgs.nixlore.dev>
References: <96115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96115#issuecomment-782590756
X-GitHub-Login: debarshiray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very happy to see your interest in Toolbox!

> it wanted flatpak for some reason.

I just wanted to point out that Toolbox doesn't actually need Flatpak proper. It's just the `flatpak-session-helper` daemon which is a D-Bus session service that comes from `flatpak.git` but is completely separate from the rest of Flatpak. In fact, in Fedora, we ship it is a separate isolated sub-package. The purpose behind this daemon is to keep certain configuration files in the container's `/etc` synchronized with their counterparts in the host. eg., `/etc/resolv.conf`, `/etc/localtime`, etc..

Anyway, good news is that these days, since Toolbox 0.0.97, the `flatpak-session-helper` daemon is no longer used for newly created containers, because the functionality has been absorbed into Toolbox itself. One big reason was to enable rootful Toolbox containers (ie., `sudo toolbox create ...`). Older, preexisting containers will continue to use the daemon, though.
