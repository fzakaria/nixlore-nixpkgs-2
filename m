From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add LTS version of GnuPG and update libgcrypt to latest LTS version
Date: Fri, 24 Feb 2023 19:09:15 +0000
Message-ID: <215109.c1444286317@nixpkgs.nixlore.dev>
In-Reply-To: <215109@nixpkgs.nixlore.dev>
References: <215109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215109#issuecomment-1444286317
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi and @winterqt you've been so very helpful in moving forward with other PRs (#194099, #215699), mind lending a hand here to get the right people involved to get eyes on this PR?
> 
> The main question to resolve is what should happen with the [patches](https://github.com/NixOS/nixpkgs/pull/215109/files#diff-c0bb3e8e8b06eb65026e7344e056ac3509ce758d8f9f61fa451d04287668700eR15-R27) that do not apply (cleanly)? Once that is resolved I feel the PR is ready for review.

I am not familiar with `gnupg`, thus I can only provide general review guidance that might not be in line with maintaners' preferences:

1. Avoid using `common.nix` and just inline the contents into all versions you provide.
2. Check if patches that failed to apply are already upstreamed. Some of them look like backports. But you are introducing older versions. Who nows what we need to backport compared to latest one.
3. Avoid the suffixes like `libgcrypt-lts`. Using versioned ones like `libgcrypt_1_8` where needed should be enough.

Generally if there are no known problems with latest version and there are no packages that rely on outdated versions I would suggest not to provide outdated versions. Especially for security packages. Upstream should know better when to release.
