From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Tue, 04 Apr 2023 10:59:19 +0000
Message-ID: <222536.c1495767052@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1495767052
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>           networks.tower = { # the SSID is the key;  I assume all networks *must* have an SSID right?

Adding to what @mweinelt commented, indexing by SSID is also not possible since two BSS can technically advertise under the same SSID (but different BSSID). Indexing by BSSID instead is also not trivial, since the BSSID may be derived automatically by hostapd and/or the device driver, so you don't want to be required to specify that. Maybe this can be made easier by using artificial (meaningless) keys instead, but I'm not sure yet. The main issue is that hostapd maintains a weird connection between logical interfaces names and bss defintions. (Suggestions are welcome)

> OpenWRT has some pretty nice auto configure scripts to automatically set the capabilities and calculates the center frequency. 

In this PR I was mainly focusing on making the module cover hostapd's abilities. There definitely are things we could learn from what OpenWRT does, so that may be something to investigate for the future. :)

> So wifi6 usage doesn't have to wait for upstream to release a new version maybe this line:
> 
>     require_he=${bool01 radioCfg.wifi6.require}
>
> Can be replaced with:
>
>     ${optionalString radioCfg.wifi6.require "require_he=1"}

Sure, probably better that way. I'll also change some other options that are not strictly required to be included each time.
