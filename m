From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs: add pinContentIDList option
Date: Fri, 15 Apr 2022 19:41:34 +0000
Message-ID: <147050.c1100320408@nixpkgs.nixlore.dev>
In-Reply-To: <147050@nixpkgs.nixlore.dev>
References: <147050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147050#issuecomment-1100320408
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what @Luflosi was referring to here was that we shouldn't implement this logic in systemd, or maintain the code for it in nixpkgs.

There's some problematic corner cases - like timeouts for not found pins, and retry behaviour, which *can't* be properly modelled in systemd - which is why this logic should really be moved to a separate binary, which could then be packaged in nixpkgs (and other distros).
