From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi: fix nss module
Date: Mon, 05 Oct 2020 11:38:55 +0000
Message-ID: <99530.c703576288@nixpkgs.nixlore.dev>
In-Reply-To: <99530@nixpkgs.nixlore.dev>
References: <99530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99530#issuecomment-703576288
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I need to give this a bit of thought,  `resolved/networkd` has its own  MDNS resolver built-in; and this will actually _break_ when people want to use `resolved`'s built-in support for resolving mDNS (which allows you to configure mDNS per interface using `.network` files). 

If you don't explicitly disable the responder (by setting `MulticastDNS=resolve` or `MulticastDNS=false`) other things will break in combination with Avahi too I think.  

@lopsided98 if you set `MulticastDNS=false`

Also see the notes about this in the Arch wiki : https://wiki.archlinux.org/index.php/Avahi

OTOH the arch wiki has the same order as you're proposing here; so this is probably fine?
