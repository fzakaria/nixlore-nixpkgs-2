From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alsamixer broken in nixos-unstable
Date: Mon, 31 Jan 2022 21:24:22 +0000
Message-ID: <157442.c1026225546@nixpkgs.nixlore.dev>
In-Reply-To: <157442@nixpkgs.nixlore.dev>
References: <157442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157442#issuecomment-1026225546
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welp after diving through alsa sources ("how did this ever work??" etc.), finally figured out it's related to a patch we removed (and more to the story).

See: #157352 for a proposed fix.

#154276 is where the patch was removed, but didn't remove the bits that relied upon setting "libs." in asoundrc (search our tree for `libs.` to see what I mean-- the PR above removes them for pulseaudio and other places (pulse, jack, pipewire, I think)).

Hmm.
