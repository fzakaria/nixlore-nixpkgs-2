From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow use of "mac" as a pinentry flavor
Date: Fri, 30 Jun 2023 23:26:07 +0000
Message-ID: <240819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240819
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
At present, the _pkgs/tools/security/pinentry/default.nix_ file defines six supported flavors:
- _curses_
- _emacs_
- _gnome3_
- _gtk2_
- _tty_
- _qt_

The sibling _mac.nix_ file allows use of the _pinentry-mac_ program, but it doesn't enroll it as a supported flavor. Configuration options such as `services.gpg-agent.pinentryFlavor` then don't work correctly with _pinentry-mac_.

### Steps To Reproduce
1. Add "pinentry_mac" to the `home.packages` configuration option.
2. Set the `services.gpg-agent.pinentryFlavor` to "mac".
3. Observe that this configuration is not valid, making it difficult to set the "pinentry-program" option for _gpg-agent_.

### Expected behavior
If the the current operating system is Darwin, and perhaps if the "pinentry_mac" package was loaded, [add "mac" as an enabled pinentry flavor](https://github.com/NixOS/nixpkgs/blob/9790f3242da2152d5aa1976e3e4b8b414f4dd206/pkgs/tools/security/pinentry/default.nix#L5-L7).

### Additional context
I'm not sure what will happen if I try to set the "pinentry-program" option myself. I can see that I can set `services.gpg-agent.pinentryFlavor` to null, and that will disable the automatic writing the "pinentry-program" option. However, that's less convenient than the "flavor" system already in place.

### Notify maintainers
@ttuegel
@fpletz
@Steven0351
@midchildan

### Metadata
```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.5.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/qb3dg4cx5jzk3pa8szzi0ziwnqy33p50-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240819
