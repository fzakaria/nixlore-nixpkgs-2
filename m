From: "amatos" <amatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sway-unwrapped
Date: Sun, 13 Dec 2026 07:22:02 +0000
Message-ID: <601724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601724
X-GitHub-Login: amatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

1. Check out master after f08550e19 (libinput: 1.31.3 -> 1.32.0), e.g. 5845f9883 (current nixpkgs-unstable).
2. `nix build .#sway-unwrapped` on x86_64-linux.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/357159447

### Relevant log output

```console
../sway/ipc-json.c: In function 'describe_libinput_device':
../sway/ipc-json.c:1063:17: error: enumeration value 'LIBINPUT_CONFIG_SCROLL_CIRCULAR' not handled in switch [-Werror=switch]
 1063 |                 switch (libinput_device_config_scroll_get_method(device)) {
      |                 ^~~~~~
cc1: all warnings being treated as errors
ninja: build stopped: subcommand failed.
```

### Additional context

libinput 1.32.0 adds the `LIBINPUT_CONFIG_SCROLL_CIRCULAR` scroll method. Sway 1.12 builds with `-Werror`, so the unhandled enum value in `ipc-json.c` fails the build. The last successful Hydra build of sway-unwrapped on nixpkgs:unstable was before the libinput bump.

Upstream sway already handles it in https://github.com/swaywm/sway/commit/1652c54b73f67df17b7b4ab0b0f7048204aa8104 ("ipc-json, input: handle LIBINPUT_CONFIG_SCROLL_CIRCULAR"), which is not in a release yet. Backporting that commit with `fetchpatch` in `pkgs/by-name/sw/sway-unwrapped/package.nix` should fix it.

### System metadata

- system: `"x86_64-linux"`
- nixpkgs: `5845f9883`

### Notify maintainers

@c6rg0 @sotormd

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
GitHub: https://github.com/NixOS/nixpkgs/issues/601724
