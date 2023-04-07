From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: mark meta.broken if cross
Date: Fri, 07 Apr 2023 20:45:17 +0000
Message-ID: <225123.c1500629182@nixpkgs.nixlore.dev>
In-Reply-To: <225123@nixpkgs.nixlore.dev>
References: <225123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225123#issuecomment-1500629182
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What aspect of cross compilation is broken?
> If it's related to native compilation we should just disable that by default on cross.

Unfortunately it isn't just `nativeComp`.

As far as I can tell, nobody has ever been able to make emacs cross-compile without extremely invasive wizardry which would be a maintenance burden for nixpkgs.  The biggest stumbling block is emacs' "dumper", which fundamentally requires executing `hostPlatform` code in order to create the dump image.

Because of this obstacle there are a large number of other cross-compilation bugs in emacs that nobody is motivated to fix.  They are small ones, but because of the dumper problem nobody bothers to work on them.

It's a somewhat depressing situation :(
