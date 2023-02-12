From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_modemmanager:_1.18.12_=E2=86=92_1.20.4?=
Date: Sun, 12 Feb 2023 19:35:57 +0000
Message-ID: <214086.c1427114445@nixpkgs.nixlore.dev>
In-Reply-To: <214086@nixpkgs.nixlore.dev>
References: <214086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214086#issuecomment-1427114445
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh I assumed the option is not necessary anymore due to the path being [properly interpolated now](https://gitlab.freedesktop.org/mobile-broadband/ModemManager/-/blob/02d730604dd3c99770d04d9ba79e7ba4eeed1854/meson.build#L168) but did not notice that it is interpolating `sysconfdir`. Must have been using Nix 2.12 as well.

But that line does not really make sense – it is getting `sysconfdir` from the pkg-config file and then replacing it wholesale with sysconfdir of the package. And the `/etc` path is [deprecated for packages anyway](https://archlinux.org/todo/d-bus-policy-in-usrsharedbus-1systemd-instead-of-etcdbus-1systemd/).
