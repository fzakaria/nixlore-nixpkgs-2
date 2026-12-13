From: "mnixry" <mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gnuplot.aarch64-darwin
Date: Sun, 13 Dec 2026 04:30:47 +0000
Message-ID: <601670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601670
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

```
nix build "github:NixOS/nixpkgs/nixpkgs-unstable#gnuplot"
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/356987179

### Relevant log output

```console
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-7914-3599391646/ in /nix/store/a6lg4xdjxf9r40nn8iqsl7iyp2s31ihk-gnuplot-6.0.6...
gzipping man pages under /nix/store/a6lg4xdjxf9r40nn8iqsl7iyp2s31ihk-gnuplot-6.0.6/share/man/
patching script interpreter paths in /nix/store/a6lg4xdjxf9r40nn8iqsl7iyp2s31ihk-gnuplot-6.0.6
stripping (with command strip and flags -S) in /nix/store/a6lg4xdjxf9r40nn8iqsl7iyp2s31ihk-gnuplot-6.0.6/libexec /nix/store/a6lg4xdjxf9r40nn8iqsl7iyp2s31ihk-gnuplot-6.0.6/bin
error: builder for '/nix/store/gccifrcvhqa0w95h9q5crszrxa025n1k-gnuplot-6.0.6.drv' failed to produce output path for output 'info' at "/nix/store/r8zkbw3yrr6zgvwvjg10yh00i3fi0yqh-gnuplot-6.0.6-info"
```

### Additional context

Regression from e280b348dab8129da7285d3e0fa5cf8781f128e8 (#487343). `make -C docs install-info` is inside `postInstall = lib.optionalString withX`, which is empty on Darwin because `withX = !aquaterm && !stdenv.hostPlatform.isDarwin`, so `$info` is never created. Moving `make -C docs install-info` out of `lib.optionalString withX` should fix it.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/xq4ak5n54ijwm70j6z20pmicvfkjmz0f-source`

### Notify maintainers

@xiaoxiangmoe @wentasah

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/601670
