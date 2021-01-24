From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Sun, 24 Jan 2021 08:10:43 +0000
Message-ID: <109094.c766309258@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#issuecomment-766309258
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Before I review this, it puts `rustc` into the kernel build closure, right? Do we already depend on rustc for that? Do we want to? I’d say it’s okay, but other people might have a different opinion.

I think it's not in the closure currently. But it should not be needed for compiling the kernel even with this. The piece of code here should only be needed when assembling an initrd. Maybe the rust program should go in `all-packages`, so its built by hydra? Then most people will never see rustc anyway, except for those that build everything from scratch.
 
By the way I just started to learn rust, so if you should review this I am very much interested in opinion on style etc. as well!
