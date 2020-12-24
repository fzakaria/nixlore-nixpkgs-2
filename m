From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 247.1 -> 247.2
Date: Thu, 24 Dec 2020 01:49:44 +0000
Message-ID: <107067.c750700410@nixpkgs.nixlore.dev>
In-Reply-To: <107067@nixpkgs.nixlore.dev>
References: <107067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107067#issuecomment-750700410
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please report in the [upstream issue](https://github.com/systemd/systemd/issues/18025#issuecomment-748639581) - this is not a NixOS-specific problem, and if this isn't only related to `DNSOverTLS` (as reported there!), upstream should know, so it can be fixed.

On the NixOS side of things, we could stop automatically enabling resolved when networkd is enabled to work this around (or figure out if certain resolved options migitate this), but upstream is where this should be fixed.

I'm also not sure if reverting this single commit is a good idea, given it seems to fix a firefox crash: https://github.com/NixOS/nixpkgs/pull/107067#issuecomment-748600974

Really, the best way seems to be sorting this out upstream.
