From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages not deterministic
Date: Wed, 29 Mar 2023 18:05:47 +0000
Message-ID: <151347.c1489067754@nixpkgs.nixlore.dev>
In-Reply-To: <151347@nixpkgs.nixlore.dev>
References: <151347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151347#issuecomment-1489067754
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like people get decent results with `-j1`, but I'm afraid that the performance hit is not worth it. Given that most packages are built with `-j2` on Hydra, testing it could be interesting. Even then forcing `-j1` on downstream users may be problematic.

For GHC we'll definitely not be able to pass `-j1` (if that's even enough to get it to be deterministic).
