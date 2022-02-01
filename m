From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharness: use resholvePackage
Date: Tue, 01 Feb 2022 19:42:48 +0000
Message-ID: <157645.c1027218974@nixpkgs.nixlore.dev>
In-Reply-To: <157645@nixpkgs.nixlore.dev>
References: <157645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157645#issuecomment-1027218974
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might've worded it wrong (or misread the ipfs extension), but I think we're agreeing.

It looks like the extensions are likely to depend on functions that are already in the execution environment when they're sourced. resholve would block the build of such an extension over the missing identifiers if we tried to build it in isolation without the core (unless we give it manual override directives for each missing identifier). 

It'll either need to resolve them all at the same time, or have the core already resolved.
