From: "joshchngs" <joshchngs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcxx: link correct libcxxabi version
Date: Tue, 22 Nov 2022 12:21:13 +0000
Message-ID: <201268.c1323580335@nixpkgs.nixlore.dev>
In-Reply-To: <201268@nixpkgs.nixlore.dev>
References: <201268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201268#issuecomment-1323580335
X-GitHub-Login: joshchngs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But this is about the `stdenvBootstrapTools` issue, right?
> 
> I was able to get a shell for the failing derivation, and the issue is that `aarch64-darwin` is bootstrapped from `x86_64-darwin`, so the tools all have target prefixes like a cross toolchain. I think we can fix the build by simply doing `${targetPrefix}otool`. (We already do this for `install_name_tool` everywhere I believe.)
> 

I presume we're talking about the same [Hydra failures](https://hydra.nixos.org/build/197835103/nixlog/2) after your PR #196909

> I can make a PR for that, but would have to wait for this one to go through. You could also add it to this branch, if you want.

I've made the change on this branch, running a test build locally before I push it.
