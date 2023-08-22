From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Intel OneVPL-intel-gpu
Date: Tue, 22 Aug 2023 12:51:04 +0000
Message-ID: <249596.c1688125240@nixpkgs.nixlore.dev>
In-Reply-To: <249596@nixpkgs.nixlore.dev>
References: <249596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249596#issuecomment-1688125240
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this problem when I tried to run Jellyfin with QuickSync hardware acceleration and noticed the error that @SemMulder posted [above](https://github.com/NixOS/nixpkgs/issues/249596#issuecomment-1682251439).
I actually managed to make it work:

- Nixpkgs needs `oneVPL` and `oneVPL-intel-gpu` packages, `oneVPL` dispatches to a backend, which can be either `intel-media-sdk` or `OneVPL-intel-gpu`.
- `ffmpeg`'s flags do have to be changed. The `ffmpeg` derivation in Nixpkgs only supports `libmfx` (with `--enable-libmfx`) which calls directly into `intel-media-sdk`. To use hardware acceleration on Alder Lake and later, `ffmpeg` needs to be built with the `--enable-libvpl` flag. This uses the OneVPL dispatcher that chooses either `oneVPL-intel-gpu` or `intel-media-sdk` depending on the platform. The `--enable-libmfx` flag conflicts with `--enable-libvpl`.

I'll post my derivations when I get home. I hadn't seen the https://github.com/NixOS/nixpkgs/pull/242359 PR I'll leave some notes there (`oneVPL` would probably be a better name for that PR/package).
