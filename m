From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] 3-minute delay at boot waiting for wpa_supplicant to restart; may also result in failure to configure the wireless interface
Date: Tue, 22 Dec 2020 08:17:32 +0000
Message-ID: <107341.c749411176@nixpkgs.nixlore.dev>
In-Reply-To: <107341@nixpkgs.nixlore.dev>
References: <107341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107341#issuecomment-749411176
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there is a deadlock: udev is waiting for the `systemctl restart wpa_supplicant` command to complete, but this one is waiting for udev itself to settle.

The most likely cause is dhcpcd wanting [systemd-udev-settle](https://github.com/NixOS/nixpkgs/issues/73095).
This should really be removed because it's deprecated and always a troublemaker. For 20.09 I can only revert the commit, there is no other way around.
