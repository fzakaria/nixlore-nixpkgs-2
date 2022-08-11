From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.galois: init at 0.0.32
Date: Thu, 11 Aug 2022 09:08:36 +0000
Message-ID: <185879.c1211730162@nixpkgs.nixlore.dev>
In-Reply-To: <185879@nixpkgs.nixlore.dev>
References: <185879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185879#issuecomment-1211730162
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was unable to get pytest to parallelize the tests.

What is `nix.buildCores` set to? This is what the hook uses to determine parallel test runners.

> Using nix-shell --pure --cores 4 and setting enableParallelBuilding = true for good measure (should this be set anyway?)

Doesn't really matter unless you're actually compiling anything. The tests don't benefit from that setting.
