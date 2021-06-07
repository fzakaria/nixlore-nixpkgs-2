From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Firefox_shows_public_certificate_authorities_as_=E2=80=9Cno?= =?utf-8?q?t_recognized_by_Mozilla=E2=80=9D?=
Date: Mon, 07 Jun 2021 14:47:08 +0000
Message-ID: <126065.c856000709@nixpkgs.nixlore.dev>
In-Reply-To: <126065@nixpkgs.nixlore.dev>
References: <126065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126065#issuecomment-856000709
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (they build it with meson):

There was an attempt to build p11-kit with meson before, in #73341, although that seems to have stalled.

> `/usr/share/pki/ca-trust-source` comes from [the `ca-certificates` package](https://src.fedoraproject.org/rpms/ca-certificates/tree/rawhide), and contains `ca-bundle.trust.p11-kit`

So maybe we should also modify our `cacert` package to include this?

On a side-note, Arch Linux also seems to use a different [cacertdata2pem.py](https://github.com/archlinux/svntogit-packages/blob/master/nss/trunk/certdata2pem.py) script from us, which looks like it generates a file like this.
