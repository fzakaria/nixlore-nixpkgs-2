From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxPython: 4.1.0 -> 4.1.1
Date: Tue, 22 Feb 2022 14:13:36 +0000
Message-ID: <135607.c1047838225@nixpkgs.nixlore.dev>
In-Reply-To: <135607@nixpkgs.nixlore.dev>
References: <135607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135607#issuecomment-1047838225
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arch Linux [reverted to old wxPython/wxWidgets combination because of KiCad build issues](https://bugs.archlinux.org/task/70908) — currently they have [wxPython 4.0.7.2](https://github.com/archlinux/svntogit-community/tree/packages/python-wxpython/trunk) and [wxGTK 3.0.5.1](https://github.com/archlinux/svntogit-packages/tree/packages/wxgtk/trunk). In theory the wxGTK 3.0 branch is “stable”, but it's also rather old, and the corresponding wxPython version is really old too.

The [Flatpak for KiCad](https://github.com/flathub/org.kicad.KiCad) apparently uses unmodified wxWidgets-3.1.5 and wxPython-4.1.1 patched with [fix-wxpython-4.1.1-on-wxwidgets-3.1.5.patch](https://github.com/flathub/org.kicad.KiCad/blob/master/patches/fix-wxpython-4.1.1-on-wxwidgets-3.1.5.patch); that patch apparently comes from https://github.com/wxWidgets/Phoenix/issues/1909#issuecomment-841812523. So waiting for #157848 and then updating wxPython to build with that version of wxGTK31 using that patch may be a suitable solution. I don't know how important are the other patches mentioned in https://github.com/wxWidgets/Phoenix/issues/1961 though.
