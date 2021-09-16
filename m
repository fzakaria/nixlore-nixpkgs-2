From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.5.1 -> 0.6.0, refactor, +binlore
Date: Thu, 16 Sep 2021 03:21:34 +0000
Message-ID: <138080.c920544847@nixpkgs.nixlore.dev>
In-Reply-To: <138080@nixpkgs.nixlore.dev>
References: <138080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138080#issuecomment-920544847
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1 package failed to build:
> * [arch-install-scripts](https://gist.github.com/8bd1a7cec7d5f2721c06926e433418ba)

This is roughly expected (though `arch-install-scripts` was merged after I branched off master to do this work, so I didn't realize I'd need to prep a fix for it.) I've force-pushed a ~workaround. I'm not testing on linux, so I haven't pre-checked this...

(Note: binlore and resholve will need "real" updates to handle util-linux, but the package is big and it'll take a bit to review it all. The usage that caused the build break above *is* actually a problem--it contains an un-resolved chroot command--but this problem was already present in the package before this update, and I'd guess most people who will want to chroot with it will already have a tolerable copy of chroot on path. I don't think this PR needs to wait for it.)

> 1 suggestion:
> * warning: unused-argument
>   Unused argument: `bash`.

Force-pushed a fix.
