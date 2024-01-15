From: "BenediktBroich" <BenediktBroich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audio-sharing: init at 0.2.2
Date: Mon, 15 Jan 2024 10:08:15 +0000
Message-ID: <259976.c1891788834@nixpkgs.nixlore.dev>
In-Reply-To: <259976@nixpkgs.nixlore.dev>
References: <259976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259976#issuecomment-1891788834
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The application is using gst_all_1. And it is only supposed to work with pulseaudio [pulsesrc](https://gstreamer.freedesktop.org/documentation/pulseaudio/pulsesrc.html) ([here](https://gitlab.gnome.org/search?search=pulse&nav_source=navbar&project_id=16040&group_id=362&search_code=true&repository_ref=main)). It will only work with pipewire when backwards the compatiblity is enabled `services.pipewire.pulse.enable = true;` or `hardware.pulseaudio.enable = enable;`. I don't know how and if i am supposed to check these dependencies in this package.nix. 

@amaxine So i would propose to merge this Package and i will have a lookout for Issues tagging audio-sharing to further debug this. Otherwise i think we will not get much feedback on this. I think it is not a bug in this Application. It is caused by the Audio configuration or user permissions of the user.
