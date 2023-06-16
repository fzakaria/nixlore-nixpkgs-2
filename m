From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Fri, 16 Jun 2023 16:42:01 +0000
Message-ID: <222536.r1483794509@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#pullrequestreview-1483794509
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! I really like how this looks (and I hope I haven't annoyed you too much asking you to change all this stuff)

Another thing I'd like to see is being able to customize config generation at runtime, like what you're doing right now for e.g. passwordFile but in an externally extensible way. This would allow NixOS configurations (or other modules) to add something such as automatically detecting ht_capab based on what the adapter says (something that OpenWrt does and I potentially wanted to try getting to work in NixOS), without having to use a nixpkgs fork.

Should work by adding an option under each radio and each network that then gets put together into your makeRadioRuntimeFiles script, and then using those options to implement passwordFile and the rest of what you currently have under makeRadioRuntimeFiles.
