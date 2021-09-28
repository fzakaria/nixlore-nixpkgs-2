From: "ivan-timokhin" <ivan-timokhin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Chromedriver_can=E2=80=99t_find_libdbus_and_crashes?=
Date: Tue, 28 Sep 2021 08:56:58 +0000
Message-ID: <139547.c928993468@nixpkgs.nixlore.dev>
In-Reply-To: <139547@nixpkgs.nixlore.dev>
References: <139547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139547#issuecomment-928993468
X-GitHub-Login: ivan-timokhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also encountered this issue. I couldn't come up with a workaround so switched my nix-shell from unstable back to 21.05.

The workaround I’ve settled on is to manually set `LD_LIBRARY_PATH`, like this:
```sh
LD_LIBRARY_PATH="$(nix-build '<nixos>' -A dbus.lib --no-out-link)/lib" chromedriver --version
```
