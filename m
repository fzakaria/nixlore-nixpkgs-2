From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] pulseaudio: 14.2 -> 15.0, switch to meson, enable tests
Date: Sat, 26 Mar 2022 14:58:33 +0000
Message-ID: <160097.c1079710577@nixpkgs.nixlore.dev>
In-Reply-To: <160097@nixpkgs.nixlore.dev>
References: <160097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160097#issuecomment-1079710577
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Edit**: Nevermind, the libpulseaudio build is succeding now, no clue why it had failed before. Possibly a rece condition at check time?

Audio is working fine (built-in, USB audio, bluetooth with normal SBC codec) for me.

There is one missing feature I'd like to see landing with pulseaudio-15 in nixpkgs:
One of the main new features of this release is the support of additional bluetooth audio codecs, but this relies on gstreamer. Currently, all gstreamer-related meson flags are disabled, I suggest to enable them when bluetooth support is active.
This can be done in a follow-up PR though.
