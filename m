From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: 1.23 -> 1.24
Date: Thu, 27 Oct 2022 12:03:54 +0000
Message-ID: <194551.c1293425004@nixpkgs.nixlore.dev>
In-Reply-To: <194551@nixpkgs.nixlore.dev>
References: <194551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194551#issuecomment-1293425004
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That way the issue would most likely get discovered before getting to master. (and it would take longer time) 

If the issue ends up getting found just before merging to master with similar pressure to fix or revert quickly there isn't much point. If it's found through hydra (or similar) and there's a day or so to fix/investigate then it'd be better for me though. Well, I guess ultimately just reverting isn't such a bad thing :)

Also, thanks for the offer to build kernels, that'd really help!


So, with a real 5.10 build I could reproduce, not sure why partial build wasn't enough.
I've bisected it pahole-side, the culprit is apparently this commit: https://git.kernel.org/pub/scm/devel/pahole/pahole.git/commit/?id=35a11221b305a5204402ce7467adfdbac8971f77
so old kernel cannot handle enum64, which is reasonable enough.

With that in hand we also have a workaround: I've wrapper around pahole to `/nix/store/x97giklkshrnw71gj6zn7qpxr4wi1px7-pahole-1.24/bin/pahole "$@" --skip_encoding_btf_enum64` with v1.24's build and vmlinux builds ok.

Now for the $3 questions:
 - why does linux 5.15 appear to build? They don't have ENUM64 any more than 5.10 does (or 5.19 for that matter, it got added to v6.0 in https://git.kernel.org/torvalds/c/58a53978fdf65d12dae1798e44120efb992a3615...)
    -> Someone did the work upstream... https://git.kernel.org/stable/c/b775fbf532dc01ae53a6fc56168fd30cb4b0c658
 - I guess I'll just send something similar upstream for 5.10, are there any other stable versions we care about that require this?
   - patch sent for 5.10 https://lkml.kernel.org/r/20221027120158.2791406-1-asmadeus@codewreck.org
   - note 5.19 is EOL, so I don't consider that worth fixing (at least useless to patch upstream); we'll probably remove linux-5.19.nix soon enough.
   - conversely I don't seem to recall 5.4 and older were failing in your link, not sure if they weren't tested, if they don't have BTF enabled, or something else? Would you be able to run a build with pahole 1.24 and kernel 5.4 ?
 
Thanks!
