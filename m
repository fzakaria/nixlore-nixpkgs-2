From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Mon, 06 Nov 2023 17:41:28 +0000
Message-ID: <256230.c1795639116@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#issuecomment-1795639116
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @ConnorBaker!

I force-pushed one last time:

- The "default" `allowedPatterns` has been deduplicated (now it's enough to edit the paterns in the package) as suggested in the reviews
- I also realized that with the package visible at the top-level, it's really not a good thing to omit the metadata, so I added that and ditched the `runCommand` stuff as well
- Linked the issue opened by @layus in the code

I reran `nixosTests.nix-required-mounts` (for reference, the output looks like [so](https://gist.github.com/SomeoneSerge/1c89104caeb09f57a93cf5facd57f93e)), I also rebuilt my NixOS workstation against HEAD and checked `torch.cudaAvailable`.

I'm ready to have this merged
