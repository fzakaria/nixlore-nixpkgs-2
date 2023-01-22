From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build the large Terminus font into the kernel
Date: Sun, 22 Jan 2023 13:07:21 +0000
Message-ID: <210205.c1399479750@nixpkgs.nixlore.dev>
In-Reply-To: <210205@nixpkgs.nixlore.dev>
References: <210205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210205#issuecomment-1399479750
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm on Linux 6.1.6 and tested this PR by setting `hardware.video.hidpi.enable = true` 

Fyi, you shouldn't need to set this, the kernel doesn't care.

>the Linux console font looks still as small to me. Is there any other options should be tweaked to make it work? The DPI of my laptop is about 157.

The kernel only uses the framebuffer resolution and font dimensions to decide, so a 1080p display will default to the 8x16 font regardless of its physical size. This is another known limitation of doing things like this. The primary target of the heuristic appears to be 4k-ish screens. Looking at https://en.wikipedia.org/wiki/List_of_common_resolutions, it looks like 1080p ultrawide (2560x1080) is the smallest resolution that will deprioritize the 8x16 font. 1440p and everything larger also clear the threshold.

I have nothing better to propose until the kernel fixes user-loaded fonts. Font sizes are also hard-capped at 32x32, so there's no way to get a sensible font on 8k and up. I don't know how likely it would be for the kernel to lift that limitation, so in the long term, userspace is the best blace to fix this (plymouth decryption prompt, kmscon...).
