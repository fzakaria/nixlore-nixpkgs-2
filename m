From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: remove aligned_alloc hack on Darwin
Date: Sat, 15 Apr 2023 20:58:33 +0000
Message-ID: <226089.c1509966699@nixpkgs.nixlore.dev>
In-Reply-To: <226089@nixpkgs.nixlore.dev>
References: <226089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226089#issuecomment-1509966699
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If I understand the comment the idea is to unconditionally disable the feature to make sure the final result does not depend on macos host. Do all macos versions now implement `aligned_malloc`? Do we use hermetic headers now? (AFAIU we don't). Or will we start requiring `aligned_malloc` for all macos users who pull from hydra?
> 
> Good points. I prepared #226290 which is a compromise: non-cross `gcc` should continue to run on macOS 10.12, but cross-gcc would produce the same output as Linux `gcc` (but require macOS 10.15 to run, something newer to build).
> 
> I must admit I'm surprised this is even an issue: why doesn't a cross `gcc` use the _target_ standard library/headers for checking `aligned_alloc`? Is that a (fundamental) `gcc` problem or a `nixpkgs` problem? If the latter, I'd love to help fixing this properly.

`gcc` runs multiple `./configure` calls internally with various `--build=/--host=/--target=` options. Cor compiler itself it uses build's headers and/or host's headers. For target libraries it usually uses target headers.

It has more to do with limited `export ac_cv_func_aligned_alloc=no` interface that affects all of the `./configure` calls at the same time.
