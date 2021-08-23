From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add options for better roaming
Date: Mon, 23 Aug 2021 06:40:55 +0000
Message-ID: <118583.c903486594@nixpkgs.nixlore.dev>
In-Reply-To: <118583@nixpkgs.nixlore.dev>
References: <118583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118583#issuecomment-903486594
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't written a release note  (yet) because this PR should be backward compatible:
1. By introducing `authProtocols` I've actually enabled more protocols by default than `wpa_supplicant` original default, which is just `key_mgmt=WPA-PSK WPA-EAP`.
2. `WPA3-SAE` doesn't exist¹ if you mean WPA3 Personal, the name is `SAE`, which I've enabled by default in this PR.
3. WPA3 has never been supported (by default) in wpa_supplicant or this module: you would have to enable it by writing something like `wireless.networks.mynetwork.auth="key_mgmt=SAE";` Is this your case?

If you're sure this PR broke your config I need more details to figure out what's wrong. Can you show me your (relevant) `wireless.networks` entry?

1: If you want proof try running `set_network 0 key_mgmt WPA3-SAE` in `wpa_cli`.
