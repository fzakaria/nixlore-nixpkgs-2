From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage fails to build piston
Date: Tue, 12 Sep 2023 21:37:59 +0000
Message-ID: <245849.c1716486844@nixpkgs.nixlore.dev>
In-Reply-To: <245849@nixpkgs.nixlore.dev>
References: <245849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245849#issuecomment-1716486844
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I think I see what the problem is. The `buildNpmPackage` npm patches assume that `package-lock.json` always exists in git deps with scripts, but given it's not a hard requirement (like here), I'll have to update our patches to let that fail non-fatally

I'll try to test that in the next day or so and make a PR, if that is all that is required to fix this particular scenario with `forceGitDeps = true`
