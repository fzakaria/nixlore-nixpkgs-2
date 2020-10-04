From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.Theano: set NIX_ENFORCE_PURITY=0 for invocation of wrapped compiler
Date: Sun, 04 Oct 2020 14:58:21 +0000
Message-ID: <99516.c703267647@nixpkgs.nixlore.dev>
In-Reply-To: <99516@nixpkgs.nixlore.dev>
References: <99516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99516#issuecomment-703267647
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The settings on the temporary variables should be fully addressed with #97597.

That isn't to say though that not setting `NIX_ENFORCE_PURITY` is or isn't a good idea. That will depend on whether someone is more likely to having impure paths sneak in or have pure paths not resolve correctly.

In the past one person ran into issues due to making their home directory a symlink. This resulted in their being multiple paths to the same libraries, only one of which was recognized as being pure. Not settings `NIX_ENFORCE_PURITY` would have avoided this. Possible also if the wrapper script had set `NIX_BUILD_TOP` to `$(realpath $HOME/.theano)` instead of just `$HOME/.theano` things would also have been okay.

All I did though was advice them not to use symlinks for their home as it is generally a bad idea in my experience. For example, if `/home/me` is a symlink to `/mnt/external/home`, then `/home/me/..` is `/mnt/external` and not `/home`, which I've seen cause issues before.

It is likely also worth mentioning, now that I'm more familiar with cross compilation, technically we should have the runtime version of the buildtime compiler. This hasn't been an issue yet though as I don't think anytime is cross compiling theano.  :grin:
