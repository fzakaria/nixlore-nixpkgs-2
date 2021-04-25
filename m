From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: add support for libsrt
Date: Sun, 25 Apr 2021 20:57:04 +0000
Message-ID: <120577.c826388745@nixpkgs.nixlore.dev>
In-Reply-To: <120577@nixpkgs.nixlore.dev>
References: <120577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120577#issuecomment-826388745
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Applications like mpv and obs-studio require srt support in ffmpeg in order to listen/call on the srt (secure reliable transport) protocol.

IMO it makes sense to have a closer look at that to decide whether it makes sense to support this in `ffmpeg`. Your statement is obviously true but I have no idea how widespread SRT actually is and why you need it. I'd assume it's only relevant for live streaming (which is already limiting it's "usefulness") but the question is which major platforms are supporting it. I only performed a very quick search but https://obsproject.com/wiki/Streaming-With-SRT-Protocol#services didn't really sound reassuring at all:
> Can SRT be used with Twitch or my favorite service?
> Short answer: NO (or not yet?)
> Long answer: None of the main streaming services support the SRT protocol for ingest. Most still use RTMP (Twitch, YouTube, Facebook...). (Mixer though relies on WebRTC through its proprietary FTL protocol which OBS already supports). If you're using exclusively these services, no need to read further. [...]

Unfortunately that doesn't sound very convincing to support this protocol but that statement could be outdated, it only talks about ingest/streaming (so not relevant for `mpv`), and maybe software like Owncast already supports it.
**Edit:** Oh, and it seems also like a good idea to talk about the noticeable advantages and if some software/services supports only SRT.

That being said at least Arch Linux also enables SRT support: https://github.com/archlinux/svntogit-packages/blob/packages/ffmpeg/trunk/PKGBUILD (might make sense to look at other distributions as well).
