From: "nglen" <nglen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Wed, 05 Aug 2020 01:18:24 +0000
Message-ID: <93725.c668915412@nixpkgs.nixlore.dev>
In-Reply-To: <93725@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#issuecomment-668915412
X-GitHub-Login: nglen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found the issue in upstream `alsadatadir = join_paths('/usr', 'share', 'pulseaudio', 'alsa-mixer')`.

Since I can't reference GitLab, the commit is [this](https://github.com/PipeWire/pipewire/commit/1612f5e4d215bd5edf7d649d220b53ff1ed7c098).

I know this is the issue because manually symlinking the directory from `pulseaudio` "fixes" it.
