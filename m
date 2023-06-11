From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Sun, 11 Jun 2023 13:58:19 +0000
Message-ID: <222536.c1586176749@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1586176749
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main issue being this [gigantic list of options](https://w1.fi/cgit/hostap/tree/hostapd/config_file.c?id=4120f9d7ab12660364ca4c9dd6e6e4cb66f5342a#n2310) which we would have to manually sift through to determine whether an option is global or BSS-specific and whether it is repeatable. And we'd have to repeat that on every hostapd release.

Why? I'm not familiar with hostapd's options but from what I can figure the only thing whose position actually matters is the position of the bss setting in relation to the other settings (the other sorting I do is pretty much just so the final config file is more organized). This can be handled by dividing it into the existing structural options you already have.

You don't have to explicitly list every possible parameter, it can just be general enough so that every option can be specified, and doesn't have to forbid invalid settings (not to mention that extraConfig has the exact same problems, but on top of that doesn't allow you to use any of the nice NixOS option stuff like mkDefault).

That parser seems straight forward enough, with each line being key=value, and multiple occurrences being theoretically possible. If we can map that onto nixpkgs options, imo it would be good enough, more extensible, and easier to use, and I see no downsides except for the very unlikely case that hostapd decides to add an option into the config syntax that isn't key=value. Even then, special casing for single options (v/ht_capab would be a candidate) could in theory be added separately, like is done with services.dnsmasq.settings.server (in fact, looking at [dnsmasq](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/services/networking/dnsmasq.nix), there's even pkgs.formats.keyValue which looks like it would handle most of the generation for hostapd as well).
