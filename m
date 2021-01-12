From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kinfocenter: create symlink manually
Date: Tue, 12 Jan 2021 00:16:47 +0000
Message-ID: <107781.c758306112@nixpkgs.nixlore.dev>
In-Reply-To: <107781@nixpkgs.nixlore.dev>
References: <107781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107781#issuecomment-758306112
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 whether you want to solve it by overriding the broken symlink with a correct one or patching the [build script](https://github.com/KDE/kinfocenter/blob/c950593cf46d28894ea5e84d0ebbdbcdcaf4247e/CMakeLists.txt#L114) is just a matter of maintainer’s preference. I like to do the latter since patch failure will let me know when something changed but replacing a symlink is an easy fix to do and some maintainers might prefer that.

I suspect you @hamburger1984 is disabling the multiple outputs because they cannot find the binary output in `out`. But that is fine, we have `bin` output so it gets installed there. Just the patching of `CMakeScripts.txt` should be sufficient if you change the interpolation to `${lib.getBin systemsettings}`, `${systemsettings.bin}` or (using the fact that `bin` is first and thus the default output) just `${systemsettings}`.
