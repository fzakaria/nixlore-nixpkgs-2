From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/hostapd: Disable insecure TKIP, enable 802.11n/ac, usability
Date: Mon, 22 Jun 2020 07:08:26 +0000
Message-ID: <91188.c647330180@nixpkgs.nixlore.dev>
In-Reply-To: <91188@nixpkgs.nixlore.dev>
References: <91188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91188#issuecomment-647330180
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify, I tested that with n/ac enabled, a g-only _client_ was able to access the network as one would expect. I realise now that there's also the question of whether `hostapd` will tolerate these settings if the _AP_ hardware doesn't support them. I haven't (yet) tested this.

@aanderse well, in this case `hostapd` will accept options multiple times and take the latest value. But yes, that looks nicer. Can you point me to a canonical example of how to deprecate `extraConfig`?

If we find there is backwards-incompatibility:
If we're going to change the option structure, we should probably also consider the question of whether we should just provide a better interface, e.g. a `phy` option `[a, b, g, n, ac]` and set `hw_mode` depending on `channel`. That way we do not require the user to understand `hostapd.conf`.

If we find there is not:
We might as well remove the `hwMode` option and leave it to `settings`.
