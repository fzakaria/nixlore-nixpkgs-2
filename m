From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: FB_SIMPLE
Date: Mon, 18 Oct 2021 21:33:14 +0000
Message-ID: <142015.c946184535@nixpkgs.nixlore.dev>
In-Reply-To: <142015@nixpkgs.nixlore.dev>
References: <142015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142015#issuecomment-946184535
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I think the fix/workaround should be:

 - https://github.com/samueldr/nixpkgs/commit/92d9068052260ef30ac08b89af453cce02b1c24f

Using this branch:

 - https://github.com/samueldr/nixpkgs/commits/wip/simplefb-testing

I verified that the upcoming changes around the area with 5.15 don't cause undesirable changes on AArch64 and x86_64 using (for AArch64):

```
 $ nix-build -A pkgsCross.aarch64-multiplatform.linux_testing.configfile
```

And equivalent other linux variants.
