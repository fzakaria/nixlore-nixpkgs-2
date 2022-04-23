From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate deduplication to reduce storage and transfer
Date: Sat, 23 Apr 2022 15:48:26 +0000
Message-ID: <89380.c1107524074@nixpkgs.nixlore.dev>
In-Reply-To: <89380@nixpkgs.nixlore.dev>
References: <89380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89380#issuecomment-1107524074
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 `nix-casync` was meant as an easy POC to see if there's potential space gains by using chunking and dedup. These could be leveraged both in-transit as well as when storing on disk - for example if that protocol gets integrated into Nix (nix could use reflink copies to realize all chunks that are part of a store path). Another idea was to provide `/nix/store` as a fuse filesystem - and the necessary plumbing to stil allow booting /could/ be provided in-initrd.

I kinda got busy with various other things, so couldn't really continue working on that work, but I want to get back to it. I see you already joined the Matrix channel, I'll make sure to post updates there :-)

Note `nix-casync` currently uses desync under the hood to do the chunking - however the potential performance improvements don't really apply to our usecase, introduce a lot of complexity, and we might end up with something much simpler.
