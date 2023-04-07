From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] gst_all_1.gst-plugins-rs: init at 0.10.7, mopidy-spotify: re-init at unstable-2023-04-21
Date: Fri, 07 Apr 2023 10:56:14 +0000
Message-ID: <225143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225143
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Mopidy-Spotify is back!

This adds the [gst-plugins-rs](https://gitlab.freedesktop.org/gstreamer/gst-plugins-rs) package (for the spotify source) and adds it to Mopidy, so that those plugins are available to it

The hacky `postFetch` in gst-plugins-rs can be removed when annymosse/color-name#2 is merged (or gst-plugins-rs replaces the crate -- which I will try to make one or the other happen upstream soon, in the next month or so), and having several gstreamer-gl-based plugins from gst-plugins-rs on Darwin will depend on #223248 and the SDK bump (which I've subscribed to the relevant issues and will remove the TODO items in gst-plugins-rs as things get merged)

Given you were the maintainer of the previous `mopidy-spotify` derivation, would you like to be a maintainer on this one as well @rski?

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### nixpkgs-review

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  46 packages built:

- gst_all_1.gst-plugins-rs
- gst_all_1.gst-plugins-rs.dev
- mopidy
- mopidy-bandcamp
- mopidy-bandcamp.dist
- mopidy-iris
- mopidy-iris.dist
- mopidy-jellyfin
- mopidy-jellyfin.dist
- mopidy-local
- mopidy-local.dist
- mopidy-moped
- mopidy-moped.dist
- mopidy-mopify
- mopidy-mopify.dist
- mopidy-mpd
- mopidy-mpd.dist
- mopidy-mpris
- mopidy-mpris.dist
- mopidy-muse
- mopidy-muse.dist
- mopidy-musicbox-webclient
- mopidy-musicbox-webclient.dist
- mopidy-notify
- mopidy-notify.dist
- mopidy-podcast
- mopidy-podcast.dist
- mopidy-scrobbler
- mopidy-scrobbler.dist
- mopidy-somafm
- mopidy-somafm.dist
- mopidy-soundcloud
- mopidy-soundcloud.dist
- mopidy-spotify
- mopidy-spotify.dist
- mopidy-subidy
- mopidy-subidy.dist
- mopidy-tidal
- mopidy-tidal.dist
- mopidy-tunein
- mopidy-tunein.dist
- mopidy-youtube
- mopidy-youtube.dist
- mopidy-ytmusic
- mopidy-ytmusic.dist
- mopidy.dist

---

Result of `nixpkgs-review` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  46 packages built:

- gst_all_1.gst-plugins-rs
- gst_all_1.gst-plugins-rs.dev
- mopidy
- mopidy-bandcamp
- mopidy-bandcamp.dist
- mopidy-iris
- mopidy-iris.dist
- mopidy-jellyfin
- mopidy-jellyfin.dist
- mopidy-local
- mopidy-local.dist
- mopidy-moped
- mopidy-moped.dist
- mopidy-mopify
- mopidy-mopify.dist
- mopidy-mpd
- mopidy-mpd.dist
- mopidy-mpris
- mopidy-mpris.dist
- mopidy-muse
- mopidy-muse.dist
- mopidy-musicbox-webclient
- mopidy-musicbox-webclient.dist
- mopidy-notify
- mopidy-notify.dist
- mopidy-podcast
- mopidy-podcast.dist
- mopidy-scrobbler
- mopidy-scrobbler.dist
- mopidy-somafm
- mopidy-somafm.dist
- mopidy-soundcloud
- mopidy-soundcloud.dist
- mopidy-spotify
- mopidy-spotify.dist
- mopidy-subidy
- mopidy-subidy.dist
- mopidy-tidal
- mopidy-tidal.dist
- mopidy-tunein
- mopidy-tunein.dist
- mopidy-youtube
- mopidy-youtube.dist
- mopidy-ytmusic
- mopidy-ytmusic.dist
- mopidy.dist

---

Result of `nixpkgs-review` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  46 packages built:

- gst_all_1.gst-plugins-rs
- gst_all_1.gst-plugins-rs.dev
- mopidy
- mopidy-bandcamp
- mopidy-bandcamp.dist
- mopidy-iris
- mopidy-iris.dist
- mopidy-jellyfin
- mopidy-jellyfin.dist
- mopidy-local
- mopidy-local.dist
- mopidy-moped
- mopidy-moped.dist
- mopidy-mopify
- mopidy-mopify.dist
- mopidy-mpd
- mopidy-mpd.dist
- mopidy-mpris
- mopidy-mpris.dist
- mopidy-muse
- mopidy-muse.dist
- mopidy-musicbox-webclient
- mopidy-musicbox-webclient.dist
- mopidy-notify
- mopidy-notify.dist
- mopidy-podcast
- mopidy-podcast.dist
- mopidy-scrobbler
- mopidy-scrobbler.dist
- mopidy-somafm
- mopidy-somafm.dist
- mopidy-soundcloud
- mopidy-soundcloud.dist
- mopidy-spotify
- mopidy-spotify.dist
- mopidy-subidy
- mopidy-subidy.dist
- mopidy-tidal
- mopidy-tidal.dist
- mopidy-tunein
- mopidy-tunein.dist
- mopidy-youtube
- mopidy-youtube.dist
- mopidy-ytmusic
- mopidy-ytmusic.dist
- mopidy.dist

---

Result of `nixpkgs-review` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  46 packages built:

- gst_all_1.gst-plugins-rs
- gst_all_1.gst-plugins-rs.dev
- mopidy
- mopidy-bandcamp
- mopidy-bandcamp.dist
- mopidy-iris
- mopidy-iris.dist
- mopidy-jellyfin
- mopidy-jellyfin.dist
- mopidy-local
- mopidy-local.dist
- mopidy-moped
- mopidy-moped.dist
- mopidy-mopify
- mopidy-mopify.dist
- mopidy-mpd
- mopidy-mpd.dist
- mopidy-mpris
- mopidy-mpris.dist
- mopidy-muse
- mopidy-muse.dist
- mopidy-musicbox-webclient
- mopidy-musicbox-webclient.dist
- mopidy-notify
- mopidy-notify.dist
- mopidy-podcast
- mopidy-podcast.dist
- mopidy-scrobbler
- mopidy-scrobbler.dist
- mopidy-somafm
- mopidy-somafm.dist
- mopidy-soundcloud
- mopidy-soundcloud.dist
- mopidy-spotify
- mopidy-spotify.dist
- mopidy-subidy
- mopidy-subidy.dist
- mopidy-tidal
- mopidy-tidal.dist
- mopidy-tunein
- mopidy-tunein.dist
- mopidy-youtube
- mopidy-youtube.dist
- mopidy-ytmusic
- mopidy-ytmusic.dist
- mopidy.dist

---
GitHub: https://github.com/NixOS/nixpkgs/pull/225143
base-commit: 25f85bdcc2c6e73456568f7fc8107e6cb76febef
