From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.13 -> 0.3.15
Date: Thu, 05 Nov 2020 09:03:42 +0000
Message-ID: <102514.c722242836@nixpkgs.nixlore.dev>
In-Reply-To: <102514@nixpkgs.nixlore.dev>
References: <102514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102514#issuecomment-722242836
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh,
> Disable the bluez5 and pulse-bridge modules by default because
they interfere with pulseaudio. These options should only be
enabled if pulseaudio is removed or disabled in the system.

Since the pipewire module in NixOS [does not allow having pulseaudio at the same time as the pipewire pulse shim](https://github.com/NixOS/nixpkgs/blob/57510bf522c90c63fec9b086a42b661ffdaf43c7/nixos/modules/services/desktops/pipewire.nix#L60-L70) we can just enable the bridge module and adjust these assertions to force pulseaudio off when pipewire is enabled. Wiring up the relevant config options and nix infrastructure for this would be good at least. Can you do that @bbigras? If not, I'd say just bump to 0.3.15 and the pulse-bridge stuff can be handled in a separate PR.
