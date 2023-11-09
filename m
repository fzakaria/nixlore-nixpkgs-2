From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 09 Nov 2023 01:15:23 +0000
Message-ID: <225513.c1803010596@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1803010596
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to get onto the same page, is my understanding correct that Julia's Pkg ships pre-built binaries, and the new package set would consist of those prebuilt packages?

Yes, Julia's package ecosystem ships "JLL" packages, which contain binary artifacts. These are usually meant to link against each other and against the builtin libs of a FHS environment, so we have to do surgery on them to make them work with Nix.

> isn't it an option to compute package-names by fetching the pinned repository? Then you don't have to commit 10k lines of package names.

Yeah, I don't think `package-names.nix` serves much purpose right now, so I just deleted it.

> Is there anything I can do to help with CUDA/OpenGL support?

Your research above is already very helpful! I'd say the best way you can help is to help me get this approved and merged in its current form, and then I'd love to jump into a new CUDA/OpenGL PR with you.

Since there seems to be general consensus on my last message, I'd like to make a particular request -- we need an official Nixpkgs committer to eventually hit the merge button on this! If anyone reading this can help or knows someone who can, please raise your hand :)
