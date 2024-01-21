From: "azrdev" <azrdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add systemWide option
Date: Sun, 21 Jan 2024 11:12:57 +0000
Message-ID: <153426.c1902595900@nixpkgs.nixlore.dev>
In-Reply-To: <153426@nixpkgs.nixlore.dev>
References: <153426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153426#issuecomment-1902595900
X-GitHub-Login: azrdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A comment introduced here states
>     Enable either system or user units.  Note that for pipewire-pulse there
>     are only user units, which work in both cases.

these work as a user, e.g. `nix-shell -p pulseaudio --command pactl info` accesses  the user-`pipewire-pulse.socket` and spawns pipewire-pulse.service…

however a system service (e.g. spotifyd) trying to use pulseaudio just doesn't do anything. How would one configure that?
