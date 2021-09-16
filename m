From: "x3rAx" <x3rAx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ksnip: init at 1.9.1
Date: Thu, 16 Sep 2021 06:18:50 +0000
Message-ID: <138064.c920611365@nixpkgs.nixlore.dev>
In-Reply-To: <138064@nixpkgs.nixlore.dev>
References: <138064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138064#issuecomment-920611365
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, can someone please explain why this happens for `aarch64-linux`:

```
searching for dependencies of /nix/store/di0xhp7ibwngi2r2cwghs0pzqa3r3syv-ksnip-1.9.1/usr/bin/ksnip
  libQt5Network.so.5 -> not found!
  libQt5Xml.so.5 -> not found!
  libQt5PrintSupport.so.5 -> not found!
  libQt5DBus.so.5 -> not found!
  libQt5X11Extras.so.5 -> not found!
  libxcb-xfixes.so.0 -> not found!
  libX11.so.6 -> not found!
  libQt5Svg.so.5 -> not found!
  libQt5Widgets.so.5 -> not found!
  libQt5Gui.so.5 -> not found!
  libQt5Core.so.5 -> not found!
  libxcb.so.1 -> not found!
  libstdc++.so.6 -> not found!
autoPatchelfHook could not satisfy dependency libxcb.so.1 wanted by /nix/store/di0xhp7ibwngi2r2cwghs0pzqa3r3syv-ksnip-1.9.1/usr/bin/ksnip
...
```

EDIT:

I guess that's because in the first version of this PR I used the `.deb` file which simply is not built for `aarch64-linux`, right?
