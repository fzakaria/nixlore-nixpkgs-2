From: "mothsART" <mothsART@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mimic (Mycroft's TTS engine)
Date: Tue, 14 Sep 2021 10:55:19 +0000
Message-ID: <137373.c919040431@nixpkgs.nixlore.dev>
In-Reply-To: <137373@nixpkgs.nixlore.dev>
References: <137373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137373#issuecomment-919040431
X-GitHub-Login: mothsART
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I found a solution with https://discourse.nixos.org/t/qutebrowser-audio-on-nix-ubuntu-system/10827 inspiration.

**alsa-lib-1.2.4** doesn't containt **libasound_module_conf_pulse.so** but if i installed  **alsaPlugin**  (nix-build -A alsaPlugins '<nixpkgs>'), this works for me :
```code
ALSA_PLUGIN_DIR=/nix/store/xav6di982x004jmf0xp3zqnyiwjdlygq-alsa-plugins-1.2.2/lib/alsa-lib mimic -t "Hello world"
```
However, not really user friendly.
