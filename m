From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsm-client: 8.1.14.0 -> 8.1.15.0 & fix patching rpath with autoPatchelf
Date: Sun, 07 Aug 2022 13:00:55 +0000
Message-ID: <172372.c1207403587@nixpkgs.nixlore.dev>
In-Reply-To: <172372@nixpkgs.nixlore.dev>
References: <172372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172372#issuecomment-1207403587
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @layus, for your explanation and suggested patch.

It took me some time to grasp what the auto-patchelf script is doing, but now I can see what's happening.  I think that optimizing the linking by resolving symlinks is a good idea in general, and -- as far as I understand how dynamic linking works -- your patch should be capable of fixing the problem that occurs if the target has a different name.

`tsm-client` again builds fine and works with your patch applied to `auto-patchelf.py`, with and also without my workaround from the pull request at hand.  To test a bit further, I also rebuild `zoom-us` with your patch applied, without problems (I didn't run it, however).  For the record: All tests were based on the latest `nixos-unstable`, that is 93c57a988470c1948976b1bb70abbd5855c5b810.

This patch should probably be merged into `nixpkgs`.  Can you turn it into a pull request?  If you don't have the time, I can also offer to prepare a corresponding pull request myself.  If you prefer to completely remove this optimization, I can also go with that.
