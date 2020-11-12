From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kitty tests fail on Darwin
Date: Thu, 12 Nov 2020 19:13:56 +0000
Message-ID: <103638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103638
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Kitty's tests fail on Darwin on my system (using `master`).  AFAICT, it is working on hydra.  I've been using this derivation for a while without issues.

The test that fails has to do with falling back to a "last resort" font, and this started happening after installing "Input Fonts" on my system (through Nix and home-manager).   I've tried removing the font in Font Manager, but that doesn't fix the issue, so this might not be the problem.

**To Reproduce**
```
nix-build . -A kitty
```
**Expected behavior**

Tests pass.

**Screenshots**
```
test_shaping (kitty_tests.fonts.Rendering) ... ok
test_sprite_map (kitty_tests.fonts.Rendering) ... ok
test_utf_8_strndup (kitty_tests.glfw.TestGLFW) ... skipped 'Skipping test on macOS because glfw-cocoa.so is not built with backend_utils'

======================================================================
FAIL: test_fallback_font_not_last_resort (kitty_tests.fonts.Rendering)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-kitty-0.19.1.drv-0/source/kitty_tests/fonts.py", line 123, in test_fallback_font_not_last_resort
    self.assertRaises(ValueError, get_fallback_font, '\U0010FFFF', False, False)
    StringIO = <class '_io.StringIO'>
    buf = <_io.StringIO object at 0x1098b8700>
    orig = <_io.TextIOWrapper name='<stderr>' mode='w' encoding='utf-8'>
    self = <kitty_tests.fonts.Rendering testMethod=test_fallback_font_not_last_resort>
AssertionError: ValueError not raised by get_fallback_font

----------------------------------------------------------------------
Ran 82 tests in 1.569s

FAILED (failures=1, skipped=1)
builder for '/nix/store/nsm2xk465aali089lz46dyafhzpb5sk4-kitty-0.19.1.drv' failed with exit code 1
building '/nix/store/vd3xzgi2vrmnmvvwg1w90cim5p1845lc-kitty-0.19.1.drv'...
cannot build derivation '/nix/store/2z8jif1mi1178w8lakzp9ni8dyiy8bn8-system-applications.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/29vhmjb7cwm8j6ms8kndkn3wa1r35sfn-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4yw2lk4457v7j5bxhsvb977s5n7g9kfd-darwin-system-21.03.git.9b44093+darwin4.56f0169.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4yw2lk4457v7j5bxhsvb977s5n7g9kfd-darwin-system-21.03.git.9b44093+darwin4.56f0169.drv' failed
```
**Notify maintainers**

@tex @rvolosatovs @Luflosi

**Metadata**

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.4.0, macOS 10.15.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"nixpkgs-20.09pre240394.ca3fa9c32a4"`
 - nixpkgs: `/Users/jfelice/src/dotfiles/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- kitty
- input-fonts
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103638
