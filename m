From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: remove aligned_alloc hack on Darwin
Date: Sat, 15 Apr 2023 14:14:50 +0000
Message-ID: <226089.c1509851047@nixpkgs.nixlore.dev>
In-Reply-To: <226089@nixpkgs.nixlore.dev>
References: <226089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226089#issuecomment-1509851047
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I understand the comment the idea is to unconditionally disable the feature to make sure the final result does not depend on macos host. Do all macos versions now implement `aligned_malloc`? Do we use hermetic headers now? (AFAIU we don't). Or will we start requiring `aligned_malloc` for all macos users who pull from hydra?

Good points. I prepared https://github.com/NixOS/nixpkgs/pull/226290 which is a compromise: non-cross `gcc` should continue to run on macOS 10.12, but cross-gcc would produce the same output as Linux `gcc` (but require macOS 10.15 to run, something newer to build).

I must admit I'm surprised this is even an issue: why doesn't a cross `gcc` use the *target* standard library/headers for checking `aligned_alloc`? Is that a (fundamental) `gcc` problem or a `nixpkgs` problem? If the latter, I'd love to help fixing this properly.
