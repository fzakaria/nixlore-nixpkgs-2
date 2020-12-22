From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant service fails at boot, but starts fine after boot (with systemctl start wpa_supplicant)
Date: Tue, 22 Dec 2020 09:28:52 +0000
Message-ID: <101963.c749443985@nixpkgs.nixlore.dev>
In-Reply-To: <101963@nixpkgs.nixlore.dev>
References: <101963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101963#issuecomment-749443985
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I had to revert the fix: it's causing a long delay in the boot of a system with systemd-udev-settle.
I can only suggest to specify the interfaces manually with `networking.wireless.interfaces`, for now.
