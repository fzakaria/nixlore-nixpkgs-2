From: "ryanofsky" <ryanofsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `machinectl pull-tar` doesn't work anymore
Date: Tue, 04 May 2021 03:14:57 +0000
Message-ID: <108158.c831659372@nixpkgs.nixlore.dev>
In-Reply-To: <108158@nixpkgs.nixlore.dev>
References: <108158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108158#issuecomment-831659372
X-GitHub-Login: ryanofsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same bug. I'm not sure exactly how this results in the read-only file system error but on a non-nixos system I observe temporary files being written to paths like:

```
/var/lib/machines/.#tard03fabc7d2666278/var/...
```

while on nixos the temporary paths instead look like:

```
/var/lib/machines/.#/nix/store/sg7xqwqwg9aizcl4mcg7w1kkiwxrvg06-gnutar-1.34/bin/tar6aea77d8a9d43b6c/var/...
```

Aside from the fact that the paths are extra long and nested I don't see where the read-only file system error comes from, but clearly the systemd-import code is getting confused by the nix package layout and trying to read and write things to weird places.
