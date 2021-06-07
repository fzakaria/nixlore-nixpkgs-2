From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Firefox_shows_public_certificate_authorities_as_=E2=80=9Cno?= =?utf-8?q?t_recognized_by_Mozilla=E2=80=9D?=
Date: Mon, 07 Jun 2021 15:07:37 +0000
Message-ID: <126065.c856016837@nixpkgs.nixlore.dev>
In-Reply-To: <126065@nixpkgs.nixlore.dev>
References: <126065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126065#issuecomment-856016837
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On a side-note, Arch Linux also seems to use a different [cacertdata2pem.py](https://github.com/archlinux/svntogit-packages/blob/master/nss/trunk/certdata2pem.py) script from us, which looks like it generates a file like this.

Yes, and apparently it's even the same script as [the one used in Fedora](https://src.fedoraproject.org/rpms/ca-certificates/blob/rawhide/f/certdata2pem.py).

> So maybe we should also modify our `cacert` package to include this?

Yes, this would make sense. Fedora treats the p11-kit format as the master one, and [generates all other formats from it](https://src.fedoraproject.org/rpms/ca-certificates/blob/rawhide/f/update-ca-trust):
```sh
/usr/bin/p11-kit extract --format=openssl-bundle --filter=certificates --overwrite --comment $DEST/openssl/ca-bundle.trust.crt
/usr/bin/p11-kit extract --format=pem-bundle --filter=ca-anchors --overwrite --comment --purpose server-auth $DEST/pem/tls-ca-bundle.pem
/usr/bin/p11-kit extract --format=pem-bundle --filter=ca-anchors --overwrite --comment --purpose email $DEST/pem/email-ca-bundle.pem
/usr/bin/p11-kit extract --format=pem-bundle --filter=ca-anchors --overwrite --comment --purpose code-signing $DEST/pem/objsign-ca-bundle.pem
/usr/bin/p11-kit extract --format=java-cacerts --filter=ca-anchors --overwrite --purpose server-auth $DEST/java/cacerts
/usr/bin/p11-kit extract --format=edk2-cacerts --filter=ca-anchors --overwrite --purpose=server-auth $DEST/edk2/cacerts.bin
```
Doing it like this, however, would bring `p11-kit` into the dependency chain of `cacerts`, which might not be desired.

And we will need to do something with [`nixos/modules/security/ca.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/ca.nix) — these options should also affect the contents of `ca-bundle.trust.p11-kit` somehow.
