From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Wed, 22 Mar 2023 16:00:17 +0000
Message-ID: <222536.rc1145057781@nixpkgs.nixlore.dev>
In-Reply-To: <222536.rc1144859048@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.rc1144859048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1145057781
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hostapd/default.nix b/pkgs/os-specific/linux/hostapd/default.nix

Again, I can eliminate duplicates if this is the way you want it to be. I initially made it explicit because options cannot be disabled by specifying `CONFIG_ABC=n` (it mostly counts as yes if they are defined in any way) thus it felt cleaner to me.

The existing config also had duplicates (CONFIG_IEEE80211AC=y, CONFIG_IEEE80211N=y), and invalid entries (CONFIG_INTERNETWORKING=y), so I just threw it away and started anew (maybe too rash).
