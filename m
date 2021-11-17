From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: 94.0 -> 94.0.1
Date: Wed, 17 Nov 2021 20:53:31 +0000
Message-ID: <145005.c972004230@nixpkgs.nixlore.dev>
In-Reply-To: <145005@nixpkgs.nixlore.dev>
References: <145005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145005#issuecomment-972004230
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @mweinelt,

after the update I have a strange issue when using firefox-package from unstable: When connected to a Bluetooth device and using e.g. YouTube the tab would crash within the first minute. I tried to use firefox-bin with crash-reporter to get further details, but the package still uses 94.0 which is not affected from my tests. Even running firefox from terminal does not show more related information's.

I also tried the "firefox-beta-bin" and the problem seems to not happen there too. I'm using XServer with LightDM, i3wm and pluse-audio.

Relevant config:
```
hardware.bluetooth.package = pkgs.bluezFull;
hardware.pulseaudio = {
  enable = true;

  /**
   * Bluetooth-Module not needed anymore!
   *
   * @see
   * https://github.com/EHfive/pulseaudio-modules-bt/issues/154
   * https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/merge_requests/440
   * https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/merge_requests/476
  */
  extraModules = [];
  # Use full build here for package with bluetooth support
  package = pkgs.pulseaudioFull;
  support32Bit = true;
};
sound.enable = true;
```

Do you have an idea?
