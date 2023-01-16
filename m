From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_[staging]_stdenv:_gcc=5F11_=E2=86=92_gcc=5F12?=
Date: Mon, 16 Jan 2023 03:20:15 +0000
Message-ID: <206907.rc1070789436@nixpkgs.nixlore.dev>
In-Reply-To: <206907.rc1070737086@nixpkgs.nixlore.dev>
References: <206907@nixpkgs.nixlore.dev> <206907.rc1070737086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206907#discussion_r1070789436
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14086,7 +14086,7 @@ with pkgs;
>        num =
>          if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then 6
>          else if (stdenv.targetPlatform.isAarch64 && stdenv.isLinux) then 9

Yeah it gives essentially the same error it does for GCC 11. Please don't delay the merge of this commit for this reason.

We have made a lot of progress on this issue and have a (somewhat unsatisfactory) solution ready to go now once GCC 12 lands, but hope to get the underlying bootstrap issue fixed before 23.05. See [#208412](https://github.com/NixOS/nixpkgs/issues/208412) for some context. I wonder if some of the x86_64-linux failures are beginning to be caused by that same issue.
