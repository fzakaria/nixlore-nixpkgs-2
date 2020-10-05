From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picard crashes: Could not find the Qt platform plugin "xcb"
Date: Mon, 05 Oct 2020 21:56:15 +0000
Message-ID: <99458.c703910777@nixpkgs.nixlore.dev>
In-Reply-To: <99458@nixpkgs.nixlore.dev>
References: <99458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99458#issuecomment-703910777
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**I think we need to programmatically find all inconsistent packages.** Almost every package with multiple qt5 versions in its closure is probably broken, and this should not stem from my commit, but root in 3cbcc14eef897607c50be4a9918d88614ea9881e or earlier¹, as this one set qt-5.14 for all `python*Packages`. `pyqt5` used 5.14 even before. From c88f3adb1793cd3b007baff0292cf1fa8d0ab1e6 until my commit (7abb57c7b5eaa9aa34ea289fc1e23ed259547bdb) some pkgs might not have been broken anymore, because c88f3adb1793cd3b007baff0292cf1fa8d0ab1e6 accidentally reset `python*Packages` to use qt-5.15 again. This, in turn, broke at least `pyqt5_with_qtwebkit`.

**The fix is almost trivial once the broken package is discovered**, since all you need to do is use qt-5.14 for the package. Or you call the package with `python*Packages.callPackage`. The package then inherits the right qt5 version from `python*Packages`. In the package one should use `pythonPackages` in this case, not `python3Packages`. This is because in the python scope (`pythonInterpreters`/`python*Packages`) the former is always set to the current python version, while the latter is inherited from the global scope (`pkgs/top-level/all-packages.nix`).

¹ **Edit:** Earlier is in fact 282aadbd36c6f75cde7abf62562020f7d1c15341, 282aadbd36c6f75cde7abf62562020f7d1c15341.
