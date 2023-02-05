From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Quodlibet D-Bus interface doesn't work
Date: Sun, 05 Feb 2023 11:59:41 +0000
Message-ID: <214736.c1417617955@nixpkgs.nixlore.dev>
In-Reply-To: <214736@nixpkgs.nixlore.dev>
References: <214736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214736#issuecomment-1417617955
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the dbus service file points to a wrong path

```bash
$ cat /nix/store/6m1w86ri6nl57bccj9l07nsgg7gf472k-quodlibet-4.5.0/share/dbus-1/services/net.sacredchao.QuodLibet.service
[D-BUS Service]
Name=net.sacredchao.QuodLibet
Exec=/nix/store/65cp4izx3bllnwqn7c7dhrq9h9gmjkal-python3-3.10.9/bin/quodlibet
$ ls /nix/store/65cp4izx3bllnwqn7c7dhrq9h9gmjkal-python3-3.10.9/bin/quodlibet
No such file or directory
```

The original file is https://github.com/quodlibet/quodlibet/blob/d34690e4b85a5fc10e7733f1915b9186de2ce992/data/net.sacredchao.QuodLibet.service.in#L3 . `mkDerivation` must be replacing the `@PREFIX@` with the wrong path, but I don't know how it determines which path to use. A manual replace might be necessary...
