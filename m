From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu-5.2.0 build on unstable possibly broken.
Date: Wed, 03 Feb 2021 09:16:30 +0000
Message-ID: <111651.c772357679@nixpkgs.nixlore.dev>
In-Reply-To: <111651@nixpkgs.nixlore.dev>
References: <111651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111651#issuecomment-772357679
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@573 replace manually the line in file `pkgs/applications/virtualization/qemu/default.nix`
```
rm -f $out/share/applications/qemu.desktop
```
to
```
test -e $out/share/applications/qemu.desktop && rm -f $out/share/applications/qemu.desktop
```
