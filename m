From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bambu-studio: init at 01.06.02.04
Date: Mon, 06 Mar 2023 12:47:27 +0000
Message-ID: <206495.c1456070496@nixpkgs.nixlore.dev>
In-Reply-To: <206495@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495#issuecomment-1456070496
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome and thank you, I've re-built your changes and everything works as expected.

I could strace/tackle down the issue with "Could not open audio device for playback.", somehow bambu-studio tries to interact with alsa, I haven't had `services.pipewire.alsa.enable = true;` yet (since no other application needed this so far) and now video playback works. Since they don't have actual audio playback I assume it's a bug in the gstreamer invocation in bambu-studio.

Can we add alsa/pipewire-alsa as a dependency/suggestion to this package until they've resolved their issues? 

What's the remaining to-do for your pull request?

I primarily understand that `withEGL = false` should be changed?

Do you need any support?

**Update:** Opened an issue upstream https://github.com/bambulab/BambuStudio/issues/1426
