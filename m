From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] eiwd: init at 2.8-1
Date: Tue, 03 Jan 2023 04:56:44 +0000
Message-ID: <208844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208844
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

`eiwd` is `iwd`, minus the `dbus` dependency.  It consists of `iwd`, plus:

- a bunch of `#ifdef HAVE_DBUS` lines added, and autoconfery to enable it
- name resolution defaults to `resolvconf` instead of `systemd` (one-line change)
- inability to access `/etc/resolv.conf` is not a fatal error (one-line change)
- `ell` is vendored as a submodule to ensure consistent versions

That's it.

You control `eiwd` by simply editing files in its state directory, which it monitors for changes via `inotify()`.

I use this to manage the wifi card on my daily-driver laptop (`aarch64-linux`) and it has been a huge improvement over `wpa_supplicant`.  It works very well under `runit` (soon to be replaced with `s6`).  My only complaint is the cryptic filenames used for SSIDs which contain characters other than `[A-Za-z0-9 _-]`.

###### Things done

- [x] Inspected `git diff` against upstream `git.kernel.org/.../{iwd,ell}`
  - [x] enumerated differences from `iwd` (see bulleted list above)
  - [x] confirmed there are no [shenanigans](https://en.wikipedia.org/wiki/Shenanigans)
- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208844
base-commit: 35aa343cbaad799465b5b13ee3e4f5e78fe79aef
