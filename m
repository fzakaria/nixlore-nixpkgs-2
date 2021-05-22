From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.05 Feature Freeze
Date: Sat, 22 May 2021 08:06:50 +0000
Message-ID: <121972.c846372436@nixpkgs.nixlore.dev>
In-Reply-To: <121972@nixpkgs.nixlore.dev>
References: <121972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121972#issuecomment-846372436
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I can confirm that after a quick test, pipewire has much better support than pulseaudio (and supports much more bluetooth profiles). But I have 3 new issues with pipewire (maybe related):

- Impossible to change volume with the volume keys on the keyboard (on KDE Plasma), I need to use pavucontrol to do so
- The "volume" icon in the systray is not present anymore
- `pactl` command is not present anymore: some people seem to have this command present, and it proves useful to use command lines to change volume, like `pactl set-sink-volume @DEFAULT_SINK@ +10%` or to check that the system is using pipewire and not pulseaudio (with `pactl info`). This command is present in `pulseaudio` packages, but I'm afraid to have conflicts between pulseaudio and pipewire if I install it.

I also tried to add my user to the `audio` group, it does not change anything.

-- EDIT --
Installing kmix and plasma-pa seems to solve both the volume key and systray issues... Not sure if it's a coincidence concerning volume keys. I need to investigate if I need both of them of if I can keep only plasma-pa (I prefer the plasma-pa applet, kmix's applet seems to handle multiple outputs strangely).

So if pipewire works so much better, maybe we should propose pipewire by default and display warnings to users using pulseaudio?
