From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: use Fedora's pre-signed UEFI shim to support Secure Boot systems
Date: Wed, 27 Apr 2022 00:21:39 +0000
Message-ID: <156270.c1110371972@nixpkgs.nixlore.dev>
In-Reply-To: <156270@nixpkgs.nixlore.dev>
References: <156270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156270#issuecomment-1110371972
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I am using this on a few systems, it's really not ideal and probably not worth pursuing. I have too many things going on right now but when I return to this I plan to contribute to DeterminateSystem's `bootspec`, though I have some slight differences in opinions on how to do a certain thing or two. (Particularly I want my SB key on a Yubikey, but I think I have to actually go write a tool to do that first, etc).

This isn't ideal since it (1) effectively requires disabling second-layer of SecureBoot since I can't get mokutil to enroll the kernel hashes properly anyway (2) it seems this extra DB can be stored in NVARs that get cleared, meaning I've been locked out on two systems after upgrading the BIOS and mokutil's exception being cleared. It also just doesn't feel like that much more work to just do it the right way and use my own keys now that I have the lay of the land.
