From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio Support for Dell XPS 17 9700
Date: Fri, 10 Jan 2025 21:28:06 +0000
Message-ID: <130882.c2584286824@nixpkgs.nixlore.dev>
In-Reply-To: <130882@nixpkgs.nixlore.dev>
References: <130882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130882#issuecomment-2584286824
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: Internal mic broke again on NixOS `22.11` (both latest ZEN kernel and default `6.11.11`), the [above fix](https://github.com/NixOS/nixpkgs/issues/130882#issuecomment-2324578280) together with enabling `hardware.alsa.enablePersistence` still works, while none of the fixes described in https://github.com/NixOS/nixpkgs/issues/330685 work.

The one-line command for fixing this with ALSA (without persistence) is:
`amixer --card 1 set 'rt715 ADC 24 Mux' 'DMIC3'`
