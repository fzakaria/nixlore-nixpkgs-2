From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop (electron) audio not working with PipeWire
Date: Tue, 22 Feb 2022 18:07:53 +0000
Message-ID: <146887.c1048072304@nixpkgs.nixlore.dev>
In-Reply-To: <146887@nixpkgs.nixlore.dev>
References: <146887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146887#issuecomment-1048072304
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks alright at a glance.

* Do other pulse applications output audio?
* Is there anything in the output of `journalctl --user -u pipewire-pulse`?
* Does signal show up in `pw-top` at all?
  * If it does, which soundcard is it under? It might just be getting connected to the wrong audio output due to stale data in your stream-restore db. If that is the case, play a lengthy voicemail and while it is playing switch signal over to the output you want in pavucontrol or your patchbay application of choice.
