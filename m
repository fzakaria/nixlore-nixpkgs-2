From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant not able to associate with home wifi using default authProtocols list
Date: Tue, 28 Dec 2021 09:27:32 +0000
Message-ID: <151729.c1001962599@nixpkgs.nixlore.dev>
In-Reply-To: <151729@nixpkgs.nixlore.dev>
References: <151729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151729#issuecomment-1001962599
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made some extensive tests and I'm pretty sure I found the problem. There are actually two issues:

1. I didn't enable 802.11w support. This is required by WPA3 but it's disabled by default in wpa_supplicant and it's not turned on even when you specify `SAE` (aka WPA3).
2. If a network has mixed WPA2/WPA3 (@tfc case) and WPA3 fails, wpa_supplicant doesn't fall back to other protocols.

Optionally enabling 802.11w (with `pmf=1`) would fix issue 1, but authentication would still fail if the hardware lacks support.
So, for now I have to remove `SAE`, but I'll report this issue to wpa_supplicant.
