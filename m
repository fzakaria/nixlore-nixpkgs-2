From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sun, 22 Jan 2023 19:52:41 +0000
Message-ID: <102547.c1399590317@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-1399590317
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does "acp" stand for and how can I disable it pleasE ?

It stands for ALSA-Card-Profile, those profiles allow pipewire/pulseaudio to act smarter on devices. If disabled, pipewire presents devices as ALSA mostly. Copy /run/current-system/sw/share/wireplumber/main.lua.d/50-alsa-config.lua to ~/.config/wireplumber/main.lua.d/50-alsa-config.lua, set api.alsa.use-acp to 0. I've also set session.suspend-timeout-seconds to 0.
