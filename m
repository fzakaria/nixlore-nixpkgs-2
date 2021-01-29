From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS legacy mounting not working after recent version update (zfs: 2.0.0 -> 2.0.1)
Date: Fri, 29 Jan 2021 09:27:54 +0000
Message-ID: <110376.c769688537@nixpkgs.nixlore.dev>
In-Reply-To: <110376@nixpkgs.nixlore.dev>
References: <110376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110376#issuecomment-769688537
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've just found time to test this, thanks for the research.
> 
> The patch did indeed fix the issue for me!
> (I've checked the log output for the application of the patch).
> 
> For the sake of completeness the overlay I've applied (needed a slightly different sha256 sum for me):
> 
> ```nix
> {
>   nixpkgs.overlays = [
>     (self: super: {
>       zfs = super.zfs.overrideAttrs (old: {
>         patches = (old.patches or [ ]) ++ [
>           (super.fetchpatch {
>             url =
>               "https://github.com/openzfs/zfs/commit/03f036cbccdd8699f5fe8540ef317595a35bceb8.patch";
>             sha256 = "0b2p8ylhm5dgscjmr650gx1f3lnsvkz4hb9nlx2hllm8v50z3fl2";
>           })
>         ];
>       });
>     })
>   ];
> }
> ```

Could you make a PR adding the patch to zfs?
