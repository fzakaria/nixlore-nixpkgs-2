From: "yshym" <yshym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wluma: 4.1.0 -> 4.1.2
Date: Tue, 15 Feb 2022 23:03:27 +0000
Message-ID: <160224.c1040884542@nixpkgs.nixlore.dev>
In-Reply-To: <160224@nixpkgs.nixlore.dev>
References: <160224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160224#issuecomment-1040884542
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The documentation is still pending on #156725
> 
> Besides that, in [#156112 (comment)](https://github.com/NixOS/nixpkgs/pull/156112#issuecomment-1032573487) you mentioned gating the new dependencies based on configuration. Is this not preferable? Am I misunderstanding something?
> 
> Besides this, #159899 will introduce some changes, but these shouldn't immediately affect this PR.
> 
> Otherwise, LGTM.

- #156725 doesn't block this PR. We'll add it after it is merged
- #159899 doesn't block this PR also
- I mentioned [maximbaz's comment](https://github.com/NixOS/nixpkgs/pull/156112#issuecomment-1031973946) in the description of this PR. I thought that we can use a boolean function parameter at first. But the thing is we don't have separate dependencies for loader and driver as maximbaz had [in the Arch package](https://github.com/maximbaz/pkgbuilds/commit/176aea8165a8a6877e9a3748665f51aaff4a4a87#diff-6d88240e8b20e8fadd7de07616213ca88cafe36dccc12c4548babee773eab36eR10-R12). We have `vulkan-loader` vulkan dependency only and it is required by the wluma itself, so we can't gate any vulkan dependecies behind a boolean input
