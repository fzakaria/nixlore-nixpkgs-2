From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharness: use resholvePackage
Date: Tue, 01 Feb 2022 18:22:27 +0000
Message-ID: <157645.c1027151263@nixpkgs.nixlore.dev>
In-Reply-To: <157645@nixpkgs.nixlore.dev>
References: <157645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157645#issuecomment-1027151263
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, that's not how modern extensions work. They are `source`'d by sharness.sh, which means, all core functions are already defined. Sharness extensions won't load `sharness.sh` themselves but the tests would load `sharness.sh` and in-turn the extensions. This dependency is reversed in ipfs, because it is an older design.

So, you won't discover reverse dependencies when looking at extensions, only other dependencies that are further down the chain.
