From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix zfs legacy mount
Date: Sun, 31 Jan 2021 15:47:58 +0000
Message-ID: <111375.c770402504@nixpkgs.nixlore.dev>
In-Reply-To: <111375@nixpkgs.nixlore.dev>
References: <111375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111375#issuecomment-770402504
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-prefetch-url https://github.com/openzfs/zfs/commit/03f036cbccdd8699f5fe8540ef317595a35bceb8.patch`
> 
> which outputs this:
> 
> `0b2p8ylhm5dgscjmr650gx1f3lnsvkz4hb9nlx2hllm8v50z3fl2`
> Could it be that the patch probably changes depending on where (physical location) this url is accessed?

no, this is because fetchpatch will do some normalization before saving it to the store path, thus it changes the sha.

> I have already wondered, why I had to change the hash from the original issue, which seems to be different as well to this hash mismatch.
Anything I can try to reproduce this?

change the sha to something invalid, I usually just change something to an "a". and run the build again, the expression will then be evaluated, instead of referencing an existing store path.

> `nix-prefetch-url https://github.com/openzfs/zfs/commit/03f036cbccdd8699f5fe8540ef317595a35bceb8.patch`
> 
> which outputs this:
> 
> `0b2p8ylhm5dgscjmr650gx1f3lnsvkz4hb9nlx2hllm8v50z3fl2`

`nix-prefetch-url` will add the contents to the  nix store. which means that you will have a fixed-output-derivation that is different from what `fetchpatch` uses. That's why it works for you locally, as your `nix-prefetch-url` store contents is being referenced, but that was done locally so it can't be reproduced by @hmenke
