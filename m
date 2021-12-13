From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Mon, 13 Dec 2021 21:24:51 +0000
Message-ID: <102547.c992924441@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-992924441
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pipewire is socket-activated by systemd yes. Anything that tries to connect to pipewire proper or to the fake pulseaudio server should trigger it. However if the first thing you start is using JACK then I'm not sure how well the compat library handles it, or if your library path is even set up to point to the compat library before actual libjack by the time the application launches? Make sure to launch the application via `pw-jack` just in case.

As another workaround you can put some no-op invocation of one of the pipewire cli tools in a login script or other autostart setup. If you're feeling nostalgic you could even play a login sound with `pw-play /some/file.wav` just to make sure the pipewire server is running.
