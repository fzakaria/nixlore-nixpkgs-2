From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-kernels: 5.10.10 -> 5.10.15
Date: Sun, 21 Feb 2021 12:43:07 +0000
Message-ID: <111994.c782851950@nixpkgs.nixlore.dev>
In-Reply-To: <111994@nixpkgs.nixlore.dev>
References: <111994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111994#issuecomment-782851950
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[It defaults to off](https://github.com/zen-kernel/zen-kernel/commit/81170db5534ada1574b366fd7df75080ce5a50de) and [Arch doesn't enable it either](https://github.com/archlinux/svntogit-packages/blob/f45b63e27db2ed99d6cba119f19d88c25b2046d6/trunk/config#L22).

The CPU scheduler is a compile-time option AFAICT, so we couldn't just enable MQSS and CFS by default and then select the one we actually want at runtime.

A savy user could trivially override the zen kernels with `SCHED_MQSS=y` should they want it.  
We could provide _mqss variants of the zen kernels (and, more importantly, hydra builds) but I've never used it, so I wouldn't feel comfortable maintaining those until I have.
