From: "ryanbooker" <ryanbooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: No HDMI console output after upgrade from 21.11 ceaca998029
Date: Fri, 03 Mar 2023 07:35:56 +0000
Message-ID: <179701.c1453101445@nixpkgs.nixlore.dev>
In-Reply-To: <179701@nixpkgs.nixlore.dev>
References: <179701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179701#issuecomment-1453101445
X-GitHub-Login: ryanbooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. This doesn't work… but I think this passing the builder description for `--store`:
```
nix store ping --store 'ssh-ng://builder@localhost aarch64-linux /etc/nix/builder_ed25519 4 - - - c3NoLWVkMjU1MTkgQUFBQUMzTnphQzFsWkRJMU5URTVBQUFBSUpCV2N4Yi9CbGFxdDFhdU90RStGOFFVV3JVb3RpQzVxQkorVXVFV2RWQ2Igcm9vdEBuaXhvcwo='
```
However, this does work:
```
nix store ping --store 'ssh-ng://builder@localhost?ssh-key=/etc/nix/builder_ed25519'
```

I have listed my user in `/etc/nix/nix.conf` in `extra-trusted-users = foo` as described in the `darwin.builder` instructions.
