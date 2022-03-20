From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Sun, 20 Mar 2022 16:33:57 +0000
Message-ID: <152113.c1073286757@nixpkgs.nixlore.dev>
In-Reply-To: <152113@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#issuecomment-1073286757
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this work!

I'm using this branch successfully on NixOS with a Nvidia card.

I have also tried a tweaked version to install Resolve Studio but mine failed on the license activation step. This could be related to NixOS or it could be flakiness on the license server (see somewhat shocking thread at https://forum.blackmagicdesign.com/viewtopic.php?f=21&t=91480).

I am facing these issues though:

- Sound is not working for me at all. I have tried importing MP3, WAV, and AIFF files. I see waveforms and I'm checking all the Preferences and Mute/Unmute buttons. Not a peep. Sound works with other applications e.g. Chrome, VLC, `speaker-test`.
- Speed Editor deck (USB device) is working but I resorted to manually `chmod`'ing the `/dev/hidraw*` files (or running as root.) I'm sure there is a better way?
- Resolve seems to only start once. The second time it complains about not finding a GPU. I am working around this with a reboot.

If that is interesting to anyone my NixOS configuration is here https://gist.github.com/lukego/f2f2987fceab2a7035a295b7ff1aa989 and I'm running recent nixpkgs master branch.
