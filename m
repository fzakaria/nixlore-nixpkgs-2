From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: can't enable `connman`+`wpa_supplicant` due to missing `/etc/wpa_supplicant.conf`
Date: Tue, 24 Jan 2023 10:30:56 +0000
Message-ID: <212347.c1401701087@nixpkgs.nixlore.dev>
In-Reply-To: <212347@nixpkgs.nixlore.dev>
References: <212347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212347#issuecomment-1401701087
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the detailed report. 

I think I've never actually solved the issue with wpa_supplicant not starting without a configuration file: when I closed https://github.com/NixOS/nixpkgs/issues/23196 I meant I had solved the race condition with the daemon and networking card discovery.

The problem is that the `networking.wireless` module expects either `/etc/wpa_supplicant.conf` to exist or [something](https://github.com/NixOS/nixpkgs/blob/cdead16a444a3e5de7bc9b0af8e198b11bb01804/nixos/modules/services/networking/wpa_supplicant.nix#L55) to be configured declarative, but connman does neither: it uses dbus to control the daemon.

Unfortunately it seems the connman module is unnmantained, so no one ever fixed it.
I'll try to fix this now and write a simple test so that future changes to `networking.wireless` won't outright break it.
