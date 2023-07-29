From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtfm: init at 0.2.2
Date: Sat, 29 Jul 2023 04:55:00 +0000
Message-ID: <244326.rc1278245486@nixpkgs.nixlore.dev>
In-Reply-To: <244326.rc1278197650@nixpkgs.nixlore.dev>
References: <244326@nixpkgs.nixlore.dev> <244326.rc1278197650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244326#discussion_r1278245486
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

> What I mean is to copy the output of gi-crystal into rtfm and then use it.
> Once the compilation is over, you delete it and only copy the relevant rtfm files in $out.

I'm sorry but I don't understand what's the difference. If we want to make it work without patching `Makefile`, then we need to do several steps:
```bash
mkdir lib/gi-crystal
cp -r ${gi-crystal}/* lib/gi-crystal
mkdir bin/
mv lib/gi-crystal/bin/gi-crystal bin/
chmod +w lib/gi-crystal/src/auto
```

I think it is just unnecessary steps to be done on each package requires gi-crystal. 

And even if we do that, we still have to patch this to remove `shards install` command, because it will crash building due to `cannot fetch remote host github.com` something like this, I definitely don't remember what that error sounds like.

WDYT?
