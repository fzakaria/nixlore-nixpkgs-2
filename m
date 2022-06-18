From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-lib.nix: make packagePlatforms respect badPlatforms
Date: Sat, 18 Jun 2022 18:38:56 +0000
Message-ID: <178143.c1159534492@nixpkgs.nixlore.dev>
In-Reply-To: <178143@nixpkgs.nixlore.dev>
References: <178143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178143#issuecomment-1159534492
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can basically evaluate the Hydra jobset and then look for packages that use `unsupported-platforms`. Before this change, jobs for these would be created, after this change they would be omitted.

One of those is `VulkanMemoryAllocator` which is currently making the `maintained` job fail to evaluate.
