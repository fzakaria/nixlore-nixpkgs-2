From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pulseaudio: add hsphfpd support
Date: Tue, 10 Nov 2020 19:23:54 +0000
Message-ID: <103225.c724914573@nixpkgs.nixlore.dev>
In-Reply-To: <103225@nixpkgs.nixlore.dev>
References: <103225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103225#issuecomment-724914573
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since audio_client was removed you might want to add an assert for the package to be pulseaudio-hsphfpd. I don't think it affects anything if you use the normal pulseaudio package with hsphfpd activated but HFP probably won't work (I believe? I don't remember exactly).

As far as I understand, the `audio_client.pl` script is more of a demo application and not intended for production usage, that's why I removed it.  It is easy enough to use the patched pulseaudio server instead.  Furthermore, the `== pkgs.pulseaudio-hsphfpd` check is very brittle (e.g. it fails if you override the `pulseaudio-hsphfpd` attribute).

AFAICT all combinations of pulseaudio-hsphfpd and hsphfpd should work (and most of them even make sense):
 - Both enabled: then you get full HFP support.
 - None enabled: this is the status quo.
 - Only hsphfpd enabled, but not the patched pulseaudio: this is what you want for pipewire.
 - Patched pulseaudio, but without hsphfpd: this doesn't make too much sense, but it's explicitly supported in the code (see `legacy-hsp.c`)
