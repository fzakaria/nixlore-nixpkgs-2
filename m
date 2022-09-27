From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: super-slicer 3D rendering broken in unstable
Date: Tue, 27 Sep 2022 03:33:41 +0000
Message-ID: <193135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193135
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Try to run super-slicer from nixos-unstable, on Wayland. The 3D view doesn't render at all, and the console logs are full of `Unable to init glew library`. I'm on Wayland, haven't checked if this repros in X11 or not.

### Steps To Reproduce
Steps to reproduce the behavior:

On Wayland:

`nix shell nixos-unstable#super-slicer`
`superslicer`

### Screenshots

![foo](https://user-images.githubusercontent.com/1918/192423596-43110029-590b-46a0-b4f5-8c6328bdb526.png)

(the gray window on the RHS should be a rendered 3D canvas with a 3D printer build plate in it)

### Additional context

This appears to have been caused by the wxWidgets upgrade to 3.1.5. 3.1.5 apparently enabled EGL support by default, and this causes some incompatibility in the bowels of SuperSlicer/wxWidgets/GLEW somewhere. There seem to be ~3 options to fix, with varying degrees of grossness:

*Option 1*: FreeBSD worked around this in prusa-slicer by hacking out the `return false`: https://cgit.freebsd.org/ports/commit/?id=b519599f37853728e94aba3d2c3c9d0d1022a512 . Ew!

*Option 2*: [SuperSlicer upstream bug](https://github.com/supermerill/SuperSlicer/issues/1093) suggests rebuilding wxWidgets with `--disable-glcanvasegl` to revert to 3.1.4 behavior. I've confirmed that rebuilding wxWidgets like this in nixpkgs fixes superslicer's rendering.

Note if we do this, Kicad will need a partial revert of https://github.com/NixOS/nixpkgs/pull/191887, where it enabled EGL in kicad's build to function with the new wxWidgets. I guess the question here is whether we suspect that wxWidgets+EGL is more widely broken than just the slic3r family of programs?

*Option 3*: Prusa Slicer in nixpkgs is already being built with a forked 3.1.4 wxWidgets. SuperSlicer is explicitly overriding that back to stock 3.1.5, which is why Prusa Slicer is still working fine in unstable. I've verified that changing superslicer to use prusa3d's wxWidgets fork also fixes rendering. Most likely any 3.1.4 wxWidgets will work, but prusa3d's version is handy because it's already in nixpkgs.

This is just delaying the headaches though: at some point prusaslicer will upgrade its wxWidgets and either this will break again, or prusaslicer will be fine but then superslicer will be broken until it finishes its rebase onto newer prusaslicer (which usually takes a few months iirc).

### Notify maintainers

@tfmoraes (wxWidgets maintainer), @Moredread @thorstenweber83 (prusa-slicer/superslicer maintainers), @evils @Kiwi (kicad maintainers)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.67, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(dave): `"nixos-unstable-22.05pre356435.7f9b6e2babf, nixpkgs-20.09.4407.1c1f5649bb9"`
 - nixpkgs: `/home/dave/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193135
