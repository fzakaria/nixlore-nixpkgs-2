From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] pulseaudio: 14.2 -> 15.0, switch to meson, enable tests
Date: Mon, 21 Mar 2022 00:19:23 +0000
Message-ID: <160097.c1073382386@nixpkgs.nixlore.dev>
In-Reply-To: <160097@nixpkgs.nixlore.dev>
References: <160097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160097#issuecomment-1073382386
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a build failure for `pulseaudioFull`, see log below. Somewhere there's still a `/etc/xdg` install target path lingering around, which of course cannot be written into directly within the Nix sandbox.
Built using Nix 2.3.16, platform x86_64-linux
```
glibPreInstallPhase
glibPreInstallPhase
installing
install flags: install
[0/1] Installing files.
Installing subdir /build/pulseaudio-15.0/src/modules/alsa/mixer/paths to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/virtual-surround-7.1.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/usb-gaming-headset-output-stereo.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/usb-gaming-headset-output-mono.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/usb-gaming-headset-input.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/steelseries-arctis-output-game-common.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/steelseries-arctis-output-chat-common.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/iec958-stereo-output.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/iec958-stereo-input.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/hdmi-output-9.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/hdmi-output-8.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/hdmi-output-7.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/hdmi-output-6.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/hdmi-output-5.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/hdmi-output-4.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/hdmi-output-3.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/hdmi-output-2.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/hdmi-output-10.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/hdmi-output-1.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/hdmi-output-0.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-output.conf.common to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-output.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-output-speaker.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-output-speaker-always.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-output-mono.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-output-lineout.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-output-headphones.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-output-headphones-2.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-output-chat.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-input.conf.common to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-input.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-input-video.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-input-tvtuner.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-input-rear-mic.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-input-mic.conf.common to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-input-mic.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-input-mic-line.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-input-linein.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-input-internal-mic.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-input-internal-mic-always.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-input-headset-mic.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-input-headphone-mic.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-input-front-mic.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-input-fm.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-input-dock-mic.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/paths/analog-input-aux.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/paths
Installing subdir /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/usb-gaming-headset.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/steelseries-arctis-common-usb-audio.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/simple-headphones-mic.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/sennheiser-gsx.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/sb-omni-surround-5.1.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/native-instruments-traktorkontrol-s4.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/native-instruments-traktor-audio6.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/native-instruments-traktor-audio2.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/native-instruments-traktor-audio10.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/native-instruments-korecontroller.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/native-instruments-komplete-audio6.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/native-instruments-audio8dj.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/native-instruments-audio4dj.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/maudio-fasttrack-pro.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/kinect-audio.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/hp-tbt-dock-audio-module.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/hp-tbt-dock-120w-g2.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/force-speaker.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/force-speaker-and-int-mic.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/dell-dock-tb16-usb-audio.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/default.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/cmedia-high-speed-true-hdaudio.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/behringer-umc22.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing /build/pulseaudio-15.0/src/modules/alsa/mixer/profile-sets/audigy.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/pulseaudio/alsa-mixer/profile-sets
Installing po/af/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/af/LC_MESSAGES
Installing po/as/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/as/LC_MESSAGES
Installing po/be/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/be/LC_MESSAGES
Installing po/bg/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/bg/LC_MESSAGES
Installing po/bn_IN/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/bn_IN/LC_MESSAGES
Installing po/ca/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/ca/LC_MESSAGES
Installing po/cs/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/cs/LC_MESSAGES
Installing po/da/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/da/LC_MESSAGES
Installing po/de_CH/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/de_CH/LC_MESSAGES
Installing po/de/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/de/LC_MESSAGES
Installing po/el/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/el/LC_MESSAGES
Installing po/es/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/es/LC_MESSAGES
Installing po/fi/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/fi/LC_MESSAGES
Installing po/fr/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/fr/LC_MESSAGES
Installing po/gl/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/gl/LC_MESSAGES
Installing po/gu/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/gu/LC_MESSAGES
Installing po/he/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/he/LC_MESSAGES
Installing po/hi/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/hi/LC_MESSAGES
Installing po/hr/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/hr/LC_MESSAGES
Installing po/hu/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/hu/LC_MESSAGES
Installing po/id/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/id/LC_MESSAGES
Installing po/it/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/it/LC_MESSAGES
Installing po/ja/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/ja/LC_MESSAGES
Installing po/kk/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/kk/LC_MESSAGES
Installing po/kn/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/kn/LC_MESSAGES
Installing po/ko/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/ko/LC_MESSAGES
Installing po/lt/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/lt/LC_MESSAGES
Installing po/ml/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/ml/LC_MESSAGES
Installing po/mr/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/mr/LC_MESSAGES
Installing po/nl/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/nl/LC_MESSAGES
Installing po/nn/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/nn/LC_MESSAGES
Installing po/oc/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/oc/LC_MESSAGES
Installing po/or/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/or/LC_MESSAGES
Installing po/pa/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/pa/LC_MESSAGES
Installing po/pl/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/pl/LC_MESSAGES
Installing po/pt_BR/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/pt_BR/LC_MESSAGES
Installing po/pt/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/pt/LC_MESSAGES
Installing po/ru/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/ru/LC_MESSAGES
Installing po/sk/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/sk/LC_MESSAGES
Installing po/sr@latin/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/sr@latin/LC_MESSAGES
Installing po/sr/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/sr/LC_MESSAGES
Installing po/sv/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/sv/LC_MESSAGES
Installing po/ta/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/ta/LC_MESSAGES
Installing po/te/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/te/LC_MESSAGES
Installing po/tr/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/tr/LC_MESSAGES
Installing po/uk/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/uk/LC_MESSAGES
Installing po/zh_CN/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/zh_CN/LC_MESSAGES
Installing po/zh_TW/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/zh_TW/LC_MESSAGES
Installing po/eo/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/eo/LC_MESSAGES
Installing po/si/LC_MESSAGES/pulseaudio.mo to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/locale/si/LC_MESSAGES
Installing man/default.pa.5 to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/man/man5
Installing man/pacmd.1 to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/man/man1
Installing man/pasuspender.1 to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/man/man1
Installing man/pulse-cli-syntax.5 to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/man/man5
Installing man/pulse-daemon.conf.5 to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/man/man5
Installing man/pulseaudio.1 to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/man/man1
Installing man/start-pulseaudio-x11.1 to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/man/man1
Installing man/pacat.1 to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/man/man1
Installing man/pactl.1 to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/man/man1
Installing man/pulse-client.conf.5 to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/man/man5
Installing man/padsp.1 to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/man/man1
Installing man/pax11publish.1 to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/man/man1
Installing src/libpulsecommon-15.0.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulseaudio
Installing src/pulse/libpulse.so.0.24.0 to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib
Installing src/pulse/libpulse-simple.so.0.1.1 to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib
Installing src/pulse/libpulse-mainloop-glib.so.0.0.6 to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib
Installing src/pulsecore/libpulsecore-15.0.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulseaudio
Installing src/pulsecore/libavahi-wrap.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/pulsecore/libcli.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/pulsecore/libprotocol-cli.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/pulsecore/libprotocol-http.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/pulsecore/libprotocol-native.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/pulsecore/libprotocol-simple.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/daemon/pulseaudio to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/bin
Installing src/daemon/pulseaudio.desktop to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/etc/xdg/autostart
Installing src/daemon/daemon.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/etc/pulse
Installing src/daemon/default.pa to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/etc/pulse
Installing src/daemon/system.pa to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/etc/pulse
Installing src/modules/rtp/librtp.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/oss/liboss-util.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/alsa/libalsa-util.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/bluetooth/libbluez5-util.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/gsettings/gsettings-helper to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/libexec/pulse
Installing src/modules/raop/libraop.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/echo-cancel/libwebrtc-util.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-allow-passthrough.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-always-sink.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-always-source.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-augment-properties.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-card-restore.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-cli.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-cli-protocol-tcp.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-cli-protocol-unix.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-combine.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-combine-sink.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-default-device-restore.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-detect.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-device-manager.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-device-restore.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-filter-apply.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-filter-heuristics.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-http-protocol-tcp.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-http-protocol-unix.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-intended-roles.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-ladspa-sink.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-loopback.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-match.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-native-protocol-fd.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-native-protocol-tcp.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-native-protocol-unix.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-null-sink.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-null-source.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-position-event-sounds.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-remap-sink.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-remap-source.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-rescue-streams.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-role-cork.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-role-ducking.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-simple-protocol-tcp.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-simple-protocol-unix.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-sine.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-sine-source.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-stream-restore.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-suspend-on-idle.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-switch-on-connect.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-switch-on-port-available.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-tunnel-sink.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-tunnel-sink-new.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-tunnel-source.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-tunnel-source-new.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-virtual-sink.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-virtual-source.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-volume-restore.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-rtp-recv.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-rtp-send.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-mmkbd-evdev.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-oss.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-pipe-sink.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-pipe-source.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-alsa-card.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-alsa-sink.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-alsa-source.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-zeroconf-discover.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-zeroconf-publish.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-bluetooth-discover.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-bluetooth-policy.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-bluez5-device.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-bluez5-discover.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-console-kit.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-dbus-protocol.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-rygel-media-server.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-virtual-surround-sink.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-equalizer-sink.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-gsettings.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-jack-sink.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-jack-source.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-jackdbus-detect.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-lirc.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-raop-sink.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-raop-discover.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-systemd-login.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-udev-detect.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-hal-detect.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-x11-bell.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-x11-cork-request.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-x11-publish.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-x11-xsmp.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/modules/module-echo-cancel.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulse-15.0/modules
Installing src/utils/pacat to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/bin
Installing src/utils/pactl to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/bin
Installing src/utils/pasuspender to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/bin
Installing src/utils/pacmd to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/bin
Installing src/utils/pax11publish to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/bin
Installing src/utils/libpulsedsp.so to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/pulseaudio
Installing PulseAudioConfig.cmake to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/lib/cmake/PulseAudio
Installing /build/pulseaudio-15.0/src/pulse/cdecl.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/channelmap.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/context.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/def.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/direction.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/error.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/ext-device-manager.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/ext-device-restore.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/ext-stream-restore.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/format.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/gccmacro.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/introspect.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/mainloop-api.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/mainloop-signal.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/mainloop.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/operation.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/proplist.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/pulseaudio.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/rtclock.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/sample.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/scache.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/stream.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/subscribe.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/thread-mainloop.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/timeval.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/utf8.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/util.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/volume.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/xmalloc.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/glib-mainloop.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/src/pulse/simple.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/shell-completion/bash/pulseaudio to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/bash-completion/completions
Installing /build/pulseaudio-15.0/shell-completion/zsh/_pulseaudio to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/share/zsh/site-functions
Traceback (most recent call last):
  File "/nix/store/294w2dqblyqpn7rsx1hdk7sxyz4gmbsq-meson-0.60.3/lib/python3.9/site-packages/mesonbuild/mesonmain.py", line 138, in run
    return options.run_func(options)
  File "/nix/store/294w2dqblyqpn7rsx1hdk7sxyz4gmbsq-meson-0.60.3/lib/python3.9/site-packages/mesonbuild/minstall.py", line 771, in run
    installer.do_install(datafilename)
  File "/nix/store/294w2dqblyqpn7rsx1hdk7sxyz4gmbsq-meson-0.60.3/lib/python3.9/site-packages/mesonbuild/minstall.py", line 553, in do_install
    self.install_data(d, dm, destdir, fullprefix)
  File "/nix/store/294w2dqblyqpn7rsx1hdk7sxyz4gmbsq-meson-0.60.3/lib/python3.9/site-packages/mesonbuild/minstall.py", line 587, in install_data
    if self.do_copyfile(fullfilename, outfilename, makedirs=(dm, outdir)):
  File "/nix/store/294w2dqblyqpn7rsx1hdk7sxyz4gmbsq-meson-0.60.3/lib/python3.9/site-packages/mesonbuild/minstall.py", line 432, in do_copyfile
    dirmaker.makedirs(outdir, exist_ok=True)
  File "/nix/store/294w2dqblyqpn7rsx1hdk7sxyz4gmbsq-meson-0.60.3/lib/python3.9/site-packages/mesonbuild/minstall.py", line 108, in makedirs
    self.makedirs_impl(path, exist_ok=exist_ok)
  File "/nix/store/294w2dqblyqpn7rsx1hdk7sxyz4gmbsq-meson-0.60.3/lib/python3.9/site-packages/mesonbuild/minstall.py", line 334, in makedirs
    os.makedirs(*args, **kwargs)
  File "/nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/lib/python3.9/os.py", line 215, in makedirs
    makedirs(head, exist_ok=exist_ok)
  File "/nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/lib/python3.9/os.py", line 225, in makedirs
    mkdir(name, mode)
PermissionError: [Errno 13] Permission denied: '/etc/xdg'
Installing /build/pulseaudio-15.0/build/src/pulse/version.h to /nix/store/p413pq7s6fdslr46azn765pagmi7jsjq-pulseaudio-15.0-dev/include/pulse
Installing /build/pulseaudio-15.0/build/src/pulse/client.conf to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/etc/pulse
Installing /build/pulseaudio-15.0/build/src/daemon/start-pulseaudio-x11 to /nix/store/qhcak8bvr65k9wlknrb8564s829k376m-pulseaudio-15.0/bin
FAILED: meson-install 
/nix/store/294w2dqblyqpn7rsx1hdk7sxyz4gmbsq-meson-0.60.3/bin/meson install --no-rebuild
ninja: build stopped: subcommand failed.
builder for '/nix/store/wig2za93ynh99z10l4r5m6706mf79dbc-pulseaudio-15.0.drv' failed with exit code 1
```
