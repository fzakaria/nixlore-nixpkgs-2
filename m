From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewall: support multicast
Date: Mon, 01 Feb 2021 11:15:36 +0000
Message-ID: <111531.c770779630@nixpkgs.nixlore.dev>
In-Reply-To: <111531@nixpkgs.nixlore.dev>
References: <111531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111531#issuecomment-770779630
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feels unnecessarily coarse and exposes all UDP services that are bound to wildcards over multicast/broadcast, is this intended? Especially since multicast is basically broadcasted on many simple LAN segments and I'd assume the pkt-type is detected from the dst addr. It feels like a footgun, you didn't add `allowUnicast` either, but this comes pretty close.

Generally I think one should expose services on a port by port basis, maybe even interface scoped. Additionally I'd prefer people used `services.avahi.openFirewall` and similiar options if they aren't very familiar with firewalling.
