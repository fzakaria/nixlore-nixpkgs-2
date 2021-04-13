From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sane-backends: libsane.rules does not exist
Date: Tue, 13 Apr 2021 22:21:56 +0000
Message-ID: <119377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119377
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
in `pkgs/applications/graphics/sane/backends/generic.nix`:
```
    ./tools/sane-desc -m udev > $out/etc/udev/rules.d/49-libsane.rules || \
    cp tools/udev/libsane.rules $out/etc/udev/rules.d/49-libsane.rules
```
the file libsane.rules does not exist.

**To Reproduce**
Do a cross-compilation of sane-backends, in consequnce `sane-desc` is not executable and the fallback with cp is used.

**Expected behavior**
Cross-compilation of sane-backends should work

**Notify maintainers**
@peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119377
