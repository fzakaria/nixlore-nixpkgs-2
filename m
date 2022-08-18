From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome-shell/rt-scheduler: Failed to set RT scheduler: Operation not permitted
Date: Thu, 18 Aug 2022 15:55:58 +0000
Message-ID: <187296.c1219663437@nixpkgs.nixlore.dev>
In-Reply-To: <187296@nixpkgs.nixlore.dev>
References: <187296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187296#issuecomment-1219663437
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error message comes from:

https://gitlab.gnome.org/GNOME/mutter/-/blob/2b06e1bbad0044e093695f6689aeb687d0c8c970/src/backends/native/meta-backend-native.c#L243

So the error likely comes from:

https://gitlab.gnome.org/GNOME/mutter/-/blob/2b06e1bbad0044e093695f6689aeb687d0c8c970/src/backends/native/meta-backend-native.c#L237

Try recording the D-Bus traffic with Bustle and seeing where the “Operation not permitted” comes from.

The ibus-daemon error is unrelated and not an issue since IBus is launched by `org.freedesktop.IBus.session.GNOME.service` systemd service (though there are some issues on 22.05 that were resolved by https://github.com/NixOS/nixpkgs/pull/176881).

By the way, WORLDofPEACE is no [longer with the project](https://discourse.nixos.org/t/walking-away-from-the-project/12320).
