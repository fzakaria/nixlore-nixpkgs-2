From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopenmpt: default to supporting pulseaudio
Date: Sun, 19 Sep 2021 20:24:21 +0000
Message-ID: <138345.c922531299@nixpkgs.nixlore.dev>
In-Reply-To: <138345@nixpkgs.nixlore.dev>
References: <138345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138345#issuecomment-922531299
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically, this PR is only changing whether this particular lib has PulseAudio support built in natively. Without this PR, this particular lib is, by default, not built with native Pulse support. However, if it uses ALSA, things will still work (*) for Pulse users due to how ALSA/pulse are configured in NixOS.

If you use PipeWire, presumably you want native PipeWire support, and short of that, native Pulse support.

After this is merged, I'll probably open issues for looking at removing the config option entirely and defaulting to building with pulse everywhere. If per-packages want to make it configurable, thats one thing, but a global package overide that (somewhat needlessly) splits nixpkgs in two... Seems bad.

(*): This is what I was told, and must somewhat be true given how many things seem to be built in nixpkgs without pulse by default.
