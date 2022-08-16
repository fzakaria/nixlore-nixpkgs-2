From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinentry-mac: 0.9.4 -> 1.1.1.1
Date: Tue, 16 Aug 2022 13:50:34 +0000
Message-ID: <176203.c1216666778@nixpkgs.nixlore.dev>
In-Reply-To: <176203@nixpkgs.nixlore.dev>
References: <176203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176203#issuecomment-1216666778
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /usr/bin/ibtool --compile Main.nib Main.xib
> xcode-select: error: no developer tools were found at '/Applications/Xcode.app', and no install could be requested (perhaps no UI is present), please install manually from 'developer.apple.com'.
> make[2]: *** [Makefile:741: Main.nib] Error 1

Hmm, so I guess this is unbuildable on Hydra. I can think of 3 options to deal with this problem:

1. Generate the nib files locally and include them in Nixpkgs.
2. Set `hydraPlatforms` to `[]`. Might be problematic because it seems 100 ~ 500 packages depend on pinentry-mac.
3. Stick with pinentry-mac 0.9.4.

My preference is option 1.
