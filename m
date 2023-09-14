From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale-nginx-auth: init at 1.48.2
Date: Thu, 14 Sep 2023 07:56:53 +0000
Message-ID: <255023.c1718949651@nixpkgs.nixlore.dev>
In-Reply-To: <255023@nixpkgs.nixlore.dev>
References: <255023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255023#issuecomment-1718949651
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> don't think this makes much sense to ship together in the same derivation, it's pretty standalone (and should really be in a separate repo upstream, it's an accident of history that it's not).

It is? The README explicitly states that it is intended to run on the very same host; I don't know anything about the repo except for whats public there.

> I would make this into a separate derivation. It wouldn't be the only software that only works if other stuff is on the system (e.g. any web stuff that needs a database), and a nixos module for nginx-auth can manage toggling the right deps.

Yeah, the module would be the next step. ;)


Anyways, it's a separate derivation now. Still had to add it to all-packages because it needs Go 1.21 to build (same as the rest of tailscale)
