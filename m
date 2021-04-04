From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replace wpa_supplicant with iwd in the (minimal) iso image
Date: Sun, 04 Apr 2021 07:58:34 +0000
Message-ID: <105560.c812991613@nixpkgs.nixlore.dev>
In-Reply-To: <105560@nixpkgs.nixlore.dev>
References: <105560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105560#issuecomment-812991613
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reagarding roaming, after scavenging the wpa_supplicant mailing list I discovered 802.11r (fast transition between APs) is not enable by default, even if the support is compiled in. Basically, the default protocol choices are `key_mgmt=WPA-PSK WPA-EAP`, so to enable 802.11r you have to add `FT-PSK` manually to each `network` block in the configuration file.

Also from the mailing list, they are saying there isn't any downside to enable it, even if the network doesn't support it.
So, I think I'm going to open a PR to make the `networking.wireless.networks` a bit more structured and set `key_mgmt=WPA-PSK WPA-EAP FT-PSK` by default. 

Another idea I have to improve the roaming is to add option like `networking.wireless.scanOnLowSignal`, which configures a network scan when the signal drops below -70. This drastically improves the roaming, because by default wpa_supplicant only rescan when the signal is lost.

With these two settings roaming with wpa_supplicant is working perfectly for me.
