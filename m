From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Sun, 29 Aug 2021 18:21:59 +0000
Message-ID: <136107.c907843116@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107#issuecomment-907843116
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mesonShlibsToStaticHook: a preconfigure setup hook that replaces all shared_library calls to static_library calls in meson.build files

- How does e.g. Alpine handle this?
- Would it be possible to use environment variable too (or rather a build flag so it is more amenable to upstreaming)?


> dbus: use autoreconfHook instead of relying on provided configure script, it's much easier to patch an M4 script rather than patching a configure script **NixOS/freedesktop**

Sounds good. The next version will hopefully use Meson.

> libglvnd-meson: same as libglvnd but built with meson **primeos**

Why not do it in the main package?

> at-spi2-atk: not sure why but G_LOG_DOMAIN isn't defined

Sounds like a build system bug.

> systemdMinimal: also made systemdMinimal point to libudev-zero, this is probably not good and should be fixed by replacing every use of systemdMinimal with the use of udev when really only the latter one is needed.

Maybe we should bring back the use of `udev` attribute.

> gobject-introspection: had to disable the build of python bindings

Afraid giscanner, and therefore also bindings generation, will not work without that. But do not think bindings would work with static libraries anyway (they are loaded at runtime).

> qtbase

After #136071, it might be possible to stop linking Qt against GTK so perhaps most of this will be unnecessary for static Qt.
