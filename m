From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Fri, 08 Jan 2021 13:30:30 +0000
Message-ID: <95903.c756756467@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-756756467
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using the apple-silicon branch for a while trying to build a native ghc with it. I've only got a minor patch I'm currently evaluating: https://gist.github.com/angerman/6a930357ead5b59dc1cc979539d7071c

I'm not sure I've got the wrapping for install_name_tool right yet, and we might want one for strip as well.

The native tools retain valid signatures after having strip or install_name_tool change them; the bootstrap tools we have in nix, do not retain signatures and invalidate them, which can lead to subsequent issues when those binaries are invoked again.

GHC does something nasty here, which is how I ended up running into this. GHC's whole library setup is rather non-optimal, and results in lots of runpath entries when using the default link approach.  For a few releases GHC will use the linker to strip dead dylibs, but to also clean out the runpaths, ghc will do some post processing of libraries using install_name_tool. This however requires install_name_tool to re-generate the signatures for produced binaries to work; which it does with the shipped tools, but is still missing in the apple-silicon branch. I hope the above patch addresses this.
