From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: disable SAE by default
Date: Tue, 28 Dec 2021 12:41:12 +0000
Message-ID: <152443.r840861698@nixpkgs.nixlore.dev>
In-Reply-To: <152443@nixpkgs.nixlore.dev>
References: <152443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152443#pullrequestreview-840861698
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

WPA3 (SAE) requires 802.11w and it's no surprise that logins fail with `pmf=0`, and I firmly believe that adjusting our module towards compatibility with draft 802.11n adapters is a way in the wrong direction.

Issues like these come up when the AP requests MFP unconditionally. For that specific scenario hostapd offers the combination of `ieee80211w=0` and `sae_require_mfp=1`, so that legacy adapters can bypass MFP.
Ideally administrators would create a separate BSSID for the modern WPA3 network (with roaming, steering and all that fancyness) and the legacy WPA2 network, that offers backwards compat when required. 

Please instead enable pmf in wpa_supplicant and make that conditionally, so users of legacy hardware can disable it.
