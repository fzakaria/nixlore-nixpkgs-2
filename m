From: "gilescope" <gilescope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to work around dynamic linking problems caused by glibc updates
Date: Fri, 29 Apr 2022 14:26:23 +0000
Message-ID: <170897.c1113386369@nixpkgs.nixlore.dev>
In-Reply-To: <170897@nixpkgs.nixlore.dev>
References: <170897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170897#issuecomment-1113386369
X-GitHub-Login: gilescope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Yes, glibc has great ABI compatibility, but only one way. ". If that's the case then why is it so hard to persuade unstable nixos that maybe it should be using the latest version?

export LD_PRELOAD=/nix/store/jd21wzn6z4sw68gpk01xj33l2j4rzbjy-glibc-2.34-115/lib/libc.so.6

I am randomly preloading things that look sorta like libc in the hope that one of them migh have the right kind of elf header. We shouldn't fall in a heap when libc gets upgraded. home-manager won't even downgrade. If anyone knows what magic I should be pasting where it would be much appreciated.
(hint the one pictured above is not the magic one)
