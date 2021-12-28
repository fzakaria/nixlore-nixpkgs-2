From: "blocktrron" <blocktrron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: disable SAE by default
Date: Tue, 28 Dec 2021 16:49:39 +0000
Message-ID: <152443.c1002193515@nixpkgs.nixlore.dev>
In-Reply-To: <152443@nixpkgs.nixlore.dev>
References: <152443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152443#issuecomment-1002193515
X-GitHub-Login: blocktrron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO wpa_supplicant should allow falling back to WPA-PSK if SAE failed, but I don't think this is possible as of now.

This expectation is understandable from the POV of a person having the goal to connect to a wireless network with the SSID & passphrase. The important part here is in fact, that this behavior would allow downgrade of the key negotiation to WPA2 + disabled PMF.

That being said, if i understand the current implementation correctly, this is also the case at the moment. Someone configures a network in expectation to use WPA3-SAE without specifying the key management in its config. This configuration however will happily connect using a regular PSK AKM.

Regarding older clients: The kernel exposes management-frame protection capability to userspace. I'm not sure how wpa_supplicant handles this currently, but you might be able to exclude AKMs with PMF-enabled this way.

This is also only a compromise. The only real solution (in my opinion) would be to force the decision about the key management to use upon the user, as using wpa_supplicant is not able to do this implicitly upon first connection like e.g. NetworkManager does.

(All this is from the perspective of a User who never used NixOS, so my assumptions might be completely off track)
