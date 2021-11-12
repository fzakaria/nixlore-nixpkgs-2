From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] firefox: use rustc.llvmPackages.stdenv with LLVM bintools, fix deadlock
Date: Fri, 12 Nov 2021 11:35:12 +0000
Message-ID: <145459.c967033872@nixpkgs.nixlore.dev>
In-Reply-To: <145459@nixpkgs.nixlore.dev>
References: <145459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145459#issuecomment-967033872
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can appreciate why we need a new argument to `cc-wrapper` here, but I kind of dislike it. I think this is partially due to the awkward place LLVM is in with some many different consumers in very different bootstrapping scenarios (see also #142901 for example). I'm not sure if there's a nicer alternative in this case that is also simple to implement as a staging-next fix.

I think in this case I'd just suggest to use a different name for the thing at hand. `useLLVM` is already vague enough in its current form and here it is just supposed to do a single specific thing: How about `allowGccLibs` or `addGccToolchain` or something along those lines? It's a bit tricky because other factors play a role.
