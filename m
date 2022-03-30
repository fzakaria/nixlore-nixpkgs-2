From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3: Enabling optimisations as documented leads to duplicated packages when pulling in aiohttp or filelock
Date: Wed, 30 Mar 2022 13:11:18 +0000
Message-ID: <163639.c1083122930@nixpkgs.nixlore.dev>
In-Reply-To: <163639@nixpkgs.nixlore.dev>
References: <163639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163639#issuecomment-1083122930
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is the hooks are not being overridden. This results in them providing the default unoptimised versions. Because the other native build input also propagate these packages, but the correct ones, we get collisions.
