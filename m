From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireplumber completely broke audio and video playback
Date: Fri, 11 Mar 2022 03:48:45 +0000
Message-ID: <163066.c1064744641@nixpkgs.nixlore.dev>
In-Reply-To: <163066@nixpkgs.nixlore.dev>
References: <163066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163066#issuecomment-1064744641
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With Pulseaudio enabled (by `sound.enable = true`), Pipewire started when I opened a video on youtube, and no sooner — there was, however, no sound. Chrome connected to pulseaudio regardless. Pavucontrol reported no sound output devices available; only sound input was possible. A bit of searching in /proc indicated that pipewire was holding the audio devices open, and my sound card indeed only supports one stream at a time... but I'm unable to confirm that this is the issue.

Regardless, I was only able to make sound work by either completely disabling pipewire, or completely disabling pulseaudio.

I concur the Pipewire should be usable without making it grab the sound devices. However, how does one tell it to avoid that?
