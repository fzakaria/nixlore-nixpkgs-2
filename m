From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 6.6.0 -> 6.8.0
Date: Tue, 10 Nov 2020 16:05:16 +0000
Message-ID: <103309.c724799430@nixpkgs.nixlore.dev>
In-Reply-To: <103309@nixpkgs.nixlore.dev>
References: <103309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103309#issuecomment-724799430
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is correct `#include` pragma, the pkg-config file has `-I` flag that points to `$dev/include/dbus-1.0`.

The error actually comes from `dbus_dep.found()` being `false` here:

https://gitlab.com/libvirt/libvirt/-/blob/v6.7.0/meson.build#L1558

which should be found easily

https://gitlab.com/libvirt/libvirt/-/blob/v6.7.0/meson.build#L1027-1028

as long `pkg-config` is in `nativeBuildInputs` and `dbus` in `buildInputs`.
