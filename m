From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vieb: use p7zip instead precompiled 7z binary
Date: Sun, 08 Aug 2021 16:40:59 +0000
Message-ID: <133151.c894823379@nixpkgs.nixlore.dev>
In-Reply-To: <133151@nixpkgs.nixlore.dev>
References: <133151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133151#issuecomment-894823379
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the thing is, patchelfHook is not the most robust solution either. For example if the node package starts shipping binaries compiled with more recent glibc version that nixos, then the executable will fail at runtime.
Regarding the architecture, anyway the 7z executable from nixpkgs has the *right* architecture, so even if you replace *all* executable files named `7z*` by a symlink to the store with `find`, this will be correct.
In the end, as de facto you are maintaining this package, I'll leave the decision to you, but I think using 7z from nixpkgs seems better to me.
