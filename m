From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Thu, 22 Dec 2022 01:32:47 +0000
Message-ID: <207135.c1362285725@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1362285725
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this does in fact fix `icu` and avoid the compilation failure due to the mismatched `libgcc_s.so`. I will try to build my simple GUI system completely and see if anything else shows problems. Thanks for actually doing the legwork to test whether this is a viable approach.

I propose we wait and see how the GCC 12 upgrade moves. If that goes smoothly we can simply bump the bootstrap and mitigate this problem for longer than if we did it now. Though at some point pragmatism has to outweigh purity and I have heard there are problems with modern packages (particularly KDE) and GCC 9, so this really needs to be solved soon.

While that is happening, we can explore the possibility of revamping the bootstrap sequence to put this issue to bed. I don't personally feel too confident about having time/skill to do that, and there are some concerns about excessive iteration time for people who need to touch the stdenv. But it's the right thing to do in the end.
