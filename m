From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: prefer meson commands over ninja
Date: Tue, 31 Jan 2023 21:25:09 +0000
Message-ID: <213845.r1278044278@nixpkgs.nixlore.dev>
In-Reply-To: <213845@nixpkgs.nixlore.dev>
References: <213845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213845#pullrequestreview-1278044278
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> The reason to prefer using the Meson commands is that they take additional options (e.g. setting custom timeouts for tests — my motivation for this change).

- The functionality that is implemented in python (`meson foobar` subcommands) come with convenience targets in ninja, that run the python tools.
- The functionality that is implemented in ninja comes with a convenience target in python, that simply runs ninja.

Practically speaking, this means that if you want the default functionality, you can more or less use either entry point interchangeably.

The difference between the two is that building is purely ninja, and everything else is implemented in python. So it makes sense to run `meson test` and `meson install` directly if you want to pass additional options, but there's no advantage to running `meson compile <args>` since it will do nothing other than subprocess out to `ninja <args>`.

... Oh wait, actually that's not quite true. On Windows, `meson compile` will first run vcvarsall.bat to set up an MSVC dev cmd environment, if you're using the MSVC compiler and didn't start off in one. This functionality has no reason to exist except that ninja's feature request to not be broken by default, but rather to include functionality for loading an environment block at startup, is in limbo. You don't need this if you use a sane operating system, or if you use a mingw-based compiler even on Windows.
