From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable RANDOM_TRUST_BOOTLOADER on >= 5.4
Date: Wed, 23 Mar 2022 02:27:53 +0000
Message-ID: <165355.c1075850065@nixpkgs.nixlore.dev>
In-Reply-To: <165355@nixpkgs.nixlore.dev>
References: <165355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165355#issuecomment-1075850065
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apart from actual defects like this the bootloader is a crucial part of the bringup that if we can't trust we certainly have bigger problems. This was introduced in https://github.com/torvalds/linux/commit/428826f5358c922dc378830a1717b682c0823160 and I don't see any obvious runtime switch you could toggle.

The bigger question is whether it would be the only source, and I don't think that is the case. Also we already trust the CPU RNG which we can't audit either, so the way I see it is: the more RNG sources the merrier.
