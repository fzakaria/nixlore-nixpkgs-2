From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtfm: init at 0.2.2
Date: Sat, 29 Jul 2023 05:19:14 +0000
Message-ID: <244326.rc1278249023@nixpkgs.nixlore.dev>
In-Reply-To: <244326.rc1278197650@nixpkgs.nixlore.dev>
References: <244326@nixpkgs.nixlore.dev> <244326.rc1278197650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244326#discussion_r1278249023
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rtfm/patches/make.patch b/pkgs/applications/misc/rtfm/patches/make.patch
> @@ -0,0 +1,30 @@
> [...]
> ++++ b/Makefile	2023-07-19 12:13:44.627168135 +0300
> +@@ -4,8 +4,7 @@
> + all: configure .WAIT rtfm docsets
> + 
> + configure:
> +-	shards install
> +-	./bin/gi-crystal
> ++	gi-crystal

> I don't see the issue to do that all the time. I prefer that than patching the src.
> 
> But anyway, I was just passing by here thinking to provides new ideas, but I see that you already studied the question so I won't bother. I never used gi-crystal this is the reason why I might be wrong too.

Thanks for suggesting solutions to this problem. Patching sources was the reason why I didn't want to pack `gi-crystal`. My best idea is to make `gi-crystal` portable, this fits well with the nix ideology, but changes program behaviour.

Speaking of using gi-crystal, I understand the steps involved in implementing your idea. But others may not realize that you need to copy the `gi-crystal` directory, mv `gi-crystal` binary and change the write permissions.
