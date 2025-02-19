From: "matkijahenkilo" <matkijahenkilo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire doesn't load correct default configuration
Date: Wed, 19 Feb 2025 04:17:35 +0000
Message-ID: <180983.c2667470431@nixpkgs.nixlore.dev>
In-Reply-To: <180983@nixpkgs.nixlore.dev>
References: <180983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180983#issuecomment-2667470431
X-GitHub-Login: matkijahenkilo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can keep Auto-Mute disabled by setting `hardware.alsa.enablePersistence = true;`

Basically, it creates an alsa-store systemd service that runs `alsactl restore -gU` when starting the system, and `alsactl store -gU` when shutting down

definition: https://github.com/NixOS/nixpkgs/blob/423245005256659773c82825a9e7d5a91192ba8f/nixos/modules/services/audio/alsa.nix#L428-L453
