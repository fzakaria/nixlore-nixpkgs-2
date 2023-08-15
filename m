From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Tue, 15 Aug 2023 03:23:29 +0000
Message-ID: <247766.c1678372395@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1678372395
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that in theory it should be not possible to build mutter right now without [meson: Update the syprof wrap to 45.alpha and sysprof-6](https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/3142) (so do mutter 43 and the will-have-to-be-packaged-soon magpie).

Edit: Ugh, I guess `substituteInPlace meson.build --replace "dependency('sysprof-4')" "dependency('sysprof-6')"` should be enough to get our builds pass, if we just want the D-Bus interface path and we don't use the subprojects.

Edit 2: Pushed.
