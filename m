From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv-unwrapped: 0.34.1 -> 0.35.0
Date: Tue, 15 Nov 2022 14:20:50 +0000
Message-ID: <200914.r1180916688@nixpkgs.nixlore.dev>
In-Reply-To: <200914@nixpkgs.nixlore.dev>
References: <200914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200914#pullrequestreview-1180916688
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 200914` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- anki
- hydrus
- jellyfin-mpv-shim
- mnemosyne
- mpc-qt
- plex-mpv-shim
- sublime-music

  8 packages failed to build:

- ani-cli
- curseradio
- dmlive
- mpv-unwrapped
- python310Packages.mpv
- python39Packages.mpv
- somafm-cli
- ytfzf

Result of `nixpkgs-review pr 200914` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- anki
- hydrus
- jellyfin-media-player
- jellyfin-mpv-shim
- mnemosyne
- mpc-qt
- plex-mpv-shim
- sublime-music

  8 packages failed to build:

- ani-cli
- curseradio
- dmlive
- mpv-unwrapped
- python310Packages.mpv
- python39Packages.mpv
- somafm-cli
- ytfzf

This cannot be merged in its current state. It breaks Darwin support entirely and this is a widely-used package.

I'm generally in favour of using meson over legacy build systems but it seems that must wait until we support its dependencies on Darwin in this case.
In the case of swift, that will be quite some time; at the very least one staging-next cycle which will probably be delayed due to the release.

The update and pipewire support should be possible to realise without meson. The update is important, meson support is merely a technical nice-to-have.
