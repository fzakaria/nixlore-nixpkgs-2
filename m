From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcolor3 not working on wayland
Date: Sat, 20 Nov 2021 01:50:01 +0000
Message-ID: <146670.c974572358@nixpkgs.nixlore.dev>
In-Reply-To: <146670@nixpkgs.nixlore.dev>
References: <146670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146670#issuecomment-974572358
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`XDG_CURRENT_DESKTOP` would need to be seen by `xdg-desktop-portal.service` since it chooses portal implementation based on that.

But that is weird, `org.freedesktop.portal.Desktop` should be exposed by `xdg-desktop-portal` either way as that address is the main entry point for applications. Could you check you have the service running with `systemctl --user status xdg-desktop-portal.service`? (Though it really should be D-Bus activated.)
