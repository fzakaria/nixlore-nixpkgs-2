From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 26 Oct 2020 19:45:19 +0000
Message-ID: <100655.c716781527@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-716781527
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As can be seen [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/glibc/dont-use-system-ld-so-cache.patch#L43), there is no fixed path from which ld.so.cache is read, it is instead read from `/nix/store/<...>/etc/ld.so.cache`. Even `/etc/ld.so.preload` is not used, and instead `/etc/ld-nix.so.preload` is read, as evident from [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/glibc/dont-use-system-ld-so-preload.patch).

I am not sure why ld.so.cache is explicitly disallowed in this way in nixpkgs, though I assume that even if you removed that patch, nothing would break, since `/etc/ld.so.cache` doesn't exist anyway. I wonder if this is the only big thing that is preventing pressure-vessel from working.
