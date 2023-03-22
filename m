From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Wed, 22 Mar 2023 17:19:58 +0000
Message-ID: <222536.c1479969849@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1479969849
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure the package changes are going into the correct direction, in fact the package should probably reduce the config options to those that actually differ from upstream, instead of piling on more and more options.

In that case I can of course rebase the config for wpa_supplicant and hostapd on their current upstream defaults. Altoutgh this might have to be done periodically (e.g. when CONFIG_IEEE80211AX will become a default in the next years) to keep a clean diff.

> Finally, my worries about the module as a whole is that it is a whopping 1000 lines long now. It exposes a lot of options explicitly, which will likely require a lot of maintenance going forward. This is the reason for RFC42 and `settings` approach, in that it allows to specify a limited set of important option, while at same time providing an escape hatch by allowing custom key/value pairs at any place.

I very briefly addressed that in the PR description, the issue is that the hostapd config is parsed by a custom C parser. The format is mostly key=value pairs, but doesn't follow this rule strictly. I opted against using settings style for now because there are several caveats that I don't know how to work around. For example:

- `sae_password` is an option that can be repeated
- The whole config is order dependent. If you write `bss=wlan0_a` you enter a new context which allows most (not all) options to be respecified for that sub-configuration

There are several cases of such inconveniences, and I have no idea how that could be mapped to RFC 42 without severely limiting generality. For now I just exposed some of the available options which are actually useful for AP setup.

> Instead of your helper functions (L28+), you could use `apply` in `mkOption` to integrate the mapping logic more tightly.

Done.
