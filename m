From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Compressed firmware
Date: Fri, 13 May 2022 14:49:42 +0000
Message-ID: <172820.c1126141837@nixpkgs.nixlore.dev>
In-Reply-To: <172820@nixpkgs.nixlore.dev>
References: <172820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172820#issuecomment-1126141837
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reducing the dictionary size does actually seem to make both compression and decompression faster, so I'll make that change.
> 
> I don't particularly feel like iterating on this to find the perfect value though, so I'll suggest that as a follow-up activity to anybody who's interested.

The 2MiB value is used by upstream Linux for module compression: https://github.com/torvalds/linux/blob/e9f5cbc0c851c1cf98e4ecc5d72b5563d3fc5605/scripts/Makefile.modinst#L98 and is suggested to be used for for the kernel firmware loader selftests https://lore.kernel.org/lkml/20220421152908.4718-3-tiwai@suse.de/.

It seems like a fine value that we don't need to bikeshed on :)
