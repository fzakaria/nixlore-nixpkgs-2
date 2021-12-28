From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: disable SAE by default
Date: Tue, 28 Dec 2021 12:51:52 +0000
Message-ID: <152443.c1002089650@nixpkgs.nixlore.dev>
In-Reply-To: <152443@nixpkgs.nixlore.dev>
References: <152443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152443#issuecomment-1002089650
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> WPA3 (SAE) requires 802.11w and it's no surprise that logins fail with pmf=0, and I firmly believe that adjusting our module towards compatibility with draft 802.11n adapters is a way in the wrong direction.

I want to support WPA3, but breaking *any* working setup is not acceptable. Yes, enabling 802.11w with `pmf=1` kinda works, but older clients will still fail to authenticate. IMO `wpa_supplicant` should allow falling back to WPA-PSK if SAE failed, but I don't think this is possible as of now.

> Issues like these come up when the AP requests MFP unconditionally. For that specific scenario hostapd offers the combination of ieee80211w=0 and sae_require_mfp=1, so that legacy adapters can bypass MFP.

Unfortunately access poins are usually locked down and end users can't really configure any of this.
So, I really don't want to just blame the AP and call it a day when users report they can't access their network anymore.
