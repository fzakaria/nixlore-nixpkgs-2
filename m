From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: 3.5.1 -> 4.0
Date: Sun, 01 Nov 2020 00:32:11 +0000
Message-ID: <102185.c720007337@nixpkgs.nixlore.dev>
In-Reply-To: <102185@nixpkgs.nixlore.dev>
References: <102185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102185#issuecomment-720007337
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two notes:

The fix for seccomp's `clock_adjtime` fix is definitively in 4.0; the patch was extracted from upstream and you can see it as part of the tag (ref mlichvar/chrony@0cf506c92967c84f9ed83ba9e1be946a7fda6425)

Second, as for the patch to fix the build: it's a little more complex. Please see 5d8bd748f305b1e53882be68072d2031b0c0b587 and the comments on that commit; in short, it was originally added to fix a build failure introduced by a `libseccomp` update (undefined ref to `__SNR_ppoll`). That turned out to be a bug in `libseccomp`, which was later fixed (seccomp/libseccomp@e3647f5b6b52996bf30d0c2c1d1248e4182e1c1c), as part `libseccomp` 2.5.0, which we use today in nixpkgs. Therefore this patch is also redundant as well.
