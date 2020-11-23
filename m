From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant service fails at boot, but starts fine after boot (with systemctl start wpa_supplicant)
Date: Mon, 23 Nov 2020 21:36:14 +0000
Message-ID: <101963.c732440651@nixpkgs.nixlore.dev>
In-Reply-To: <101963@nixpkgs.nixlore.dev>
References: <101963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101963#issuecomment-732440651
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the suspicion: I ran the script with `set -x` at boot and indeed no card was found, which resulted in wpa_supplicant being started without `-i` and the usage error.
Technically, this shouldn't be a problem because the module also adds a udev rule to restart wpa_supplicant when an interface appears, but it doesn't look like it's working.
Until I figure this out, a workaround is to specify the interface with `wireless.interfaces`: this should configure a dependency on the unit file.
