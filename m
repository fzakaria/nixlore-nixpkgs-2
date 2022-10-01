From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gimp: fix build on aarch64-darwin
Date: Sat, 01 Oct 2022 15:24:47 +0000
Message-ID: <193680.r1127539324@nixpkgs.nixlore.dev>
In-Reply-To: <193680@nixpkgs.nixlore.dev>
References: <193680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193680#pullrequestreview-1127539324
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Since it seemed to conflict with what he thought initially, I asked @stephank if this approach looked fine and he said:

> I think so, yes. I think you can enable 64-bit inodes on x86_64 through defines, but I guess those are the defines that Python itself was compiled with, and apparently our build doesn't set them. So I think just checking for arm64 is fine.

I've confirmed that `resholve` builds and `resholve.tests` run clean on x86_64-darwin. With the caveat that I can't personally check on aarch64-darwin, this looks good from my perspective. Thanks for pulling at this.

Reviewed-by: abathur <abathur@users.noreply.github.com>
