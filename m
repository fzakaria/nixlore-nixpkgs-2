From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: budgie-desktop will not build with mutter 45 / libmutter-13
Date: Tue, 15 Aug 2023 04:48:42 +0000
Message-ID: <249261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249261
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

- Build budgie.budgie-desktop on the [`gnome`](https://github.com/NixOS/nixpkgs/tree/gnome) branch.

### Build log

```
Run-time dependency libmutter-12 found: NO (tried pkgconfig and cmake)
Run-time dependency libmutter-11 found: NO (tried pkgconfig and cmake)
Run-time dependency libmutter-10 found: NO (tried pkgconfig)

src/wm/meson.build:45:21: ERROR: Dependency "libmutter-10" not found, tried pkgconfig

A full log can be found at /build/source/build/meson-logs/meson-log.txt
```

### Additional context

Solution will be one of:

1. Pin mutter to 43 (we already have one for Pantheon, we also pinned gnome-settings-daemon).
2. Pin mutter to 44.
3. Package and use magpie (requires unreleased budgie-desktop commits).

Note that in my experience old mutter / mutter forks can (still) have run-time issues when using new GLib (or I-don't-know-what), previous examples (when I tried mutter 42.9 and GLib 2.76) are [this crash](https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/2955) and [this log spam](https://gitlab.gnome.org/GNOME/mutter/-/issues/2566) and it will be a nice idea to actually test the desktop on the `gnome` branch. No need to rush to a decision but according to GNOME's [schedule](https://wiki.gnome.org/FortyFive) the release should happen in a month.

These MRs might help if you have build issues with sysprof:

- [build: Fix Sysprof interface path with split sysprof package](https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/2572)
- [meson: Update the sysprof wrap to 45.alpha and sysprof-6](https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/3142)

### Notify maintainers

@FedericoSchonborn

### Metadata

*No response.*

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249261
