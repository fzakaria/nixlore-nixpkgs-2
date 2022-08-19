From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender-hip: add blender with hip support
Date: Fri, 19 Aug 2022 07:50:21 +0000
Message-ID: <187241.c1220362554@nixpkgs.nixlore.dev>
In-Reply-To: <187241@nixpkgs.nixlore.dev>
References: <187241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187241#issuecomment-1220362554
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!

> Could you explain a bit, is there a reason why we can't enable hip by default? I see it builds on ofborg, so it's not unfree, right?

Right, everything in hip is open source (MIT I think, except llvm, which has its own license).
Enabling hip by default would be nice, it would increase closure size significantly though (because it pulls in all of hip).
`nix path-info -Sh .#blender`: 1.4 GB
`nix path-info -Sh .#blender-hip`: 4.1 GB

What do you think? Should we still enable hip support by default?
