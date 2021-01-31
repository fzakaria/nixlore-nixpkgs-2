From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix zfs legacy mount
Date: Sun, 31 Jan 2021 14:56:51 +0000
Message-ID: <111375.c770394975@nixpkgs.nixlore.dev>
In-Reply-To: <111375@nixpkgs.nixlore.dev>
References: <111375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111375#issuecomment-770394975
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just tried to build this but something is going wrong.
> 
> ```
> hash mismatch in fixed-output derivation '/nix/store/qg2803fwr0fvg6k2cdvb58vm4ggkh2f6-03f036cbccdd8699f5fe8540ef317595a35bceb8.patch.drv':
>   specified: sha256-grrxQdmoUgpFpzYtSP7c2tLhQn+gmFwl06+VCqlHVyw=                                                 
>      got:    sha256-wVe7tlUaTnIMP6ugBeG3LkaS0wTG/14OaFaRvUcZfco=
> ```

Hmm weird, just tried it again (`nixos-rebuild`), and it works for me...
I have also run 

`nix-prefetch-url https://github.com/openzfs/zfs/commit/03f036cbccdd8699f5fe8540ef317595a35bceb8.patch`

which outputs this:

`0b2p8ylhm5dgscjmr650gx1f3lnsvkz4hb9nlx2hllm8v50z3fl2`
Could it be that the patch probably changes depending on where (physical location) this url is accessed?
I have already wondered, why I had to change the hash from the original issue, which seems to be different as well to this hash mismatch.
Anything I can try to reproduce this?
