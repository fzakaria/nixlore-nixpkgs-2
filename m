From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {montserrat,b612}: fix build
Date: Sun, 13 Nov 2022 11:14:44 +0000
Message-ID: <200953.c1312705055@nixpkgs.nixlore.dev>
In-Reply-To: <200953@nixpkgs.nixlore.dev>
References: <200953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200953#issuecomment-1312705055
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main reason to use this method is to avoid putting the files in the Nix store twice, since the `fetchFromGitHub` output, when used as `src`, still goes in the store, separate from the `mkDerivation` output. Normally, this makes sense, since the build step involves something like compilation of the source, but in this case `mkDerivation` is just discarding part of the `src` output, and the `src` is not used elsewhere anyway. 
 
Personally, I don't really have a strong opinion here, but I'm also not going to rewrite existing packages to be the other way, unless we actually have some established convention one way or the other (I'm unaware of such). 

I'll take a look at B612 later, unless someone else gets to it.
