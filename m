From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxPython: 4.1.0 -> 4.1.1
Date: Tue, 22 Feb 2022 06:44:21 +0000
Message-ID: <135607.c1047474827@nixpkgs.nixlore.dev>
In-Reply-To: <135607@nixpkgs.nixlore.dev>
References: <135607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135607#issuecomment-1047474827
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe there is an upstream issue for this situation or we can look how other distros handle it?

https://github.com/wxWidgets/Phoenix/issues/1961 suggests making a wxPython release that can build with system wxWidgets 3.1.5, but apparently this requires applying some patches to wxWidgets and won't work with an unmodified wxWidgets 3.1.5 release. However, a more traditional distro would probably need to do exactly that, and even NixOS may need to obey similar restrictions if there is some chance that different versions of the same shared library may end up in the dependency tree of a single executable.

> `kicad` and `kicad-unstable` build with wxPython 4.1.1 and wxGTK31 3.1.5

The existence of wxGTK31 3.1.5 probably satisfies CMake, but the resulting binaries will still have two different wxGTK versions in the dependency tree — one as a direct shared library dependency, another as a dependency of wxPython shared modules. But this may be OK if the Python code executed by the embedded Python interpreter never actually imports any wxPython modules. I'm not familiar with KiCad internals — does it always spawn a separate process to run any Python code that might use wxPython, or may it end up running some Python code of that kind in the process that also uses wxGTK directly for its GUI?

(Actually even KiCad packages built before this PR depend on two different builds of wxWidgets — the directly used `wxGTK31` with the default options and the indirect dependency through `wxPython` which is built with `withWebKit = true`; this might be safe if enabling WebKit just adds an extra shared library without changing the ABI of any other wxGTK libraries, but still is not ideal in terms of the closure size.)
