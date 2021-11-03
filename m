From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop cannot open links in the browser
Date: Wed, 03 Nov 2021 16:53:50 +0000
Message-ID: <124901.c959726964@nixpkgs.nixlore.dev>
In-Reply-To: <124901@nixpkgs.nixlore.dev>
References: <124901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124901#issuecomment-959726964
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this is somehow caused by `GDK_BACKEND`. When an Electron app launches Firefox via `xdg-open` the environment has:

    GDK_BACKEND=x11

Unsetting that by having script like:

```bash
#!/bin/sh

exec env -u GDK_BACKEND /run/current-system/sw/bin/firefox "$@"
```

in `PATH` so that it’ll be found before the real firefox binary/wrapper fixes the issue for me.

I also have `MOZ_ENABLE_WAYLAND=1` set.

As to how to properly fix this, I am not sure. Unsetting `GDK_BACKEND` in the Firefox wrapper would be too intrusive, I imagine?
