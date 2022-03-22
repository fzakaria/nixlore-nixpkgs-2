From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: unbreak mixed Pulse/Pipewire setups
Date: Tue, 22 Mar 2022 12:13:38 +0000
Message-ID: <165231.c1075100448@nixpkgs.nixlore.dev>
In-Reply-To: <165231@nixpkgs.nixlore.dev>
References: <165231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165231#issuecomment-1075100448
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything seems to work now. On my main machine, I've verified that:
* PipeWire does not conflict with the PulseAudio setup when `services.pipewire.audio.enable` isn't set to true
* the assertion that both PipeWire and PulseAudio can't be enabled kicks in when needed
* the backwards compatibility default value for `services.pipewire.audio.enable` works fine
* a pure PipeWire setup on GNOME (with `hardware.pulseaudio.enable = false` and the corresponding PipeWire options) is functional
Thanks a lot for fixing this! :)
