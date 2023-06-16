From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Fri, 16 Jun 2023 23:13:28 +0000
Message-ID: <222536.c1595443549@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1595443549
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestions, I've now changed the following things:

- Introduced a package option to be able to override the hostapd package
- Removed default definitions for SSIDs
- Moved all the runtime config generation logic to a new `dynamicConfigScripts` attrset, where new scripts can be added if necessary. One set per radio and one per network BSS of course. The module pre-fills some bss specific stuff to generate the mac allow/deny lists and to add passwords from files.

> Awesome! I really like how this looks (and I hope I haven't annoyed you too much asking you to change all this stuff)

Not at all, I'm glad for the feedback! I believe this way the PR has come a long way from the initial draft.

> Another thing I'd like to see is being able to customize config generation at runtime, like what you're doing right now for e.g. passwordFile but in an externally extensible way. This would allow NixOS configurations (or other modules) to add something such as automatically detecting ht_capab based on what the adapter says (something that OpenWrt does and I potentially wanted to try getting to work in NixOS), without having to use a nixpkgs fork.

I've also thought about that, but after seeing the amount of edge-case handling in OpenWrt I dismissed the thought for now. If you manage to do that generically this would be awesome to have in NixOS.
