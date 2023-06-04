From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Sun, 04 Jun 2023 00:02:24 +0000
Message-ID: <222536.c1575275761@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1575275761
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I've applied the final changes you suggested:

- The configuration files are now generated without unnecessary whitespace (I left some intentional line breaks for grouping options into related categories).
- I've used `mkRemovedOptionModule` on all renamed options with a explanatory message instead of relying on `mkChangedOptionModule`, since the latter unfortunately cannot be used for automatic rewriting in this complex usecase (for example `services.hostapd.ssid` would have to be rewritten as `services.hostapd.radios.${oldConfig.services.hostapd.interface}.networks.${oldConfig.services.hostapd.interface}.ssid` so the new attribute path is dependent on an old option, which isn't supported). So using `mkRemovedOptionModule` with a good message seemed like the best alternative.

Would be good to go from my side.
