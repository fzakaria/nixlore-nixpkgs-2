From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Wed, 05 Apr 2023 10:29:43 +0000
Message-ID: <222536.c1497266001@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1497266001
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm having trouble getting multiple SSIDs working. I'm probably just doing something wrong due to a lack of understanding. It seems to not like `wlan1-1`. Openwrt is able to do it on my 5Ghz interface so I don't think it's a hardware issue.

I think this is to be expected right now, I'm still in the process of testing which options hostapd additionally wants to have in such cases. Some adapters seem to require you to set the bssid manually, while others can use the driver to automatically derive that. Would you be able and willing to share the hostapd config that openwrt generated for your device? It would be immensely helpful to get another datapoint there.

**UPDATE:** I've looked at OpenWRT and noticed that they always set the bssid manually - probably for this reason. The interface names also have some hidden requirements that should probably be handled by the module directly. I'll think of a solution.
