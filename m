From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 22.2.2 -> 23.1.4
Date: Thu, 02 May 2024 11:53:14 +0000
Message-ID: <249293.c2090311805@nixpkgs.nixlore.dev>
In-Reply-To: <249293@nixpkgs.nixlore.dev>
References: <249293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249293#issuecomment-2090311805
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with dbeaver here is that all the maven packages are currently not resolved reproducible.
Each time you're trying to build it some minor difference in the chain of maven packages will be different.

To solve it the whole chain needs to be solved and patched in the source code. As this is quite a cumbersome task to do by hand apparently nobody was willing to put that much time and effort in there.

Tried all the mentioned ways from the manual of building the package (double invocation, etc) but haven't been able to solve it. My "workaround" was a small flake that allowed me to run the package as I needed.
