From: "akien-mga" <akien-mga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg.libXi pkg-config does not include xorg.libXfixes cflags
Date: Tue, 28 Feb 2023 09:25:47 +0000
Message-ID: <172748.c1447844596@nixpkgs.nixlore.dev>
In-Reply-To: <172748@nixpkgs.nixlore.dev>
References: <172748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172748#issuecomment-1447844596
X-GitHub-Login: akien-mga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't checked the Nix libXi packaging, but for the record, it should likely also depend on libXext:
```
$ cat /usr/include/X11/extensions/XInput2.h | grep include.*extensions
#include <X11/extensions/XI2.h>
#include <X11/extensions/Xge.h>
#include <X11/extensions/Xfixes.h> /* PointerBarrier */
```
(`Xge.h` is from libXext)

It wasn't spotted as an issue for Nix users on Godot because we do use and thus have a dependency on libXext explicitly for other parts of the codebase.

There might be more similar intricate cross-dependencies among X11 extensions which would be worth reviewing. Otherwise X11 projects would basically need to overlink all X11 extensions to be safe, which defeats the purpose of these extensions being packaged separately.
