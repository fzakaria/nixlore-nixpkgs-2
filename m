From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Fri, 14 May 2021 21:03:46 +0000
Message-ID: <122374.c841502502@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#issuecomment-841502502
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afontaine, the idea is that you would write a derivation for each of your dependencies, then include them in the `beamDeps` list.

That said, you may be able to use fetchMixDeps by adding a preBuild hook that copies the result of fetchMixDeps into the $TEMPDIR/deps directory.
