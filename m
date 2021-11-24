From: "msackman" <msackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 5.15 breaks bcache caches, causing data loss.
Date: Wed, 24 Nov 2021 17:47:14 +0000
Message-ID: <146384.c978097412@nixpkgs.nixlore.dev>
In-Reply-To: <146384@nixpkgs.nixlore.dev>
References: <146384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146384#issuecomment-978097412
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's an awful situation - any data loss always is. FWIW, I've used bcache in writeback mode for years and never had a problem[0]. I don't understand how the upstream kernel developers managed to not spot this in testing but there you go - it's happened. Obviously I was very lucky that the cached, and lost, data was mainly nix-store, and not my personal data.

I do think all 5.15 kernels should be removed from nixos stable right now until this issue is fixed - anything which causes data loss really ought to cause the kernel to be removed until a fix is available, IMO.

[0] But, I've only recently switched from debian unstable to nixos. Watching the two, it seems to me like Debian are rather more conservative with kernels, certainly at the moment.
