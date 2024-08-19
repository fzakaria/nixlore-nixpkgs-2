From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] wayland-scanner: split from wayland
Date: Mon, 19 Aug 2024 20:46:42 +0000
Message-ID: <214906.c2297426924@nixpkgs.nixlore.dev>
In-Reply-To: <214906@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906#issuecomment-2297426924
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another casualty of 921bd99f8de553bd45be0ed298619589f2b7fee4 `wayland-scanner: split from wayland` is `wine64Packages.wayland` on `staging`:

```
$ nix build --no-link -f. wine64Packages.wayland
...
wine64-wayland> checking for wayland-scanner... Package wayland-scanner was not found in the pkg-config search path.
wine64-wayland> Perhaps you should add the directory containing `wayland-scanner.pc'
wine64-wayland> to the PKG_CONFIG_PATH environment variable
wine64-wayland> No package 'wayland-scanner' found
wine64-wayland> no
...
wine64-wayland> configure: error: Wayland 64-bit development files not found or not new enough, the Wayland driver won't be supported.
wine64-wayland> This is an error since --with-wayland was requested.
```
