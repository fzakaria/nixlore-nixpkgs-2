From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: separateDebugInfo = true
Date: Sat, 25 Feb 2023 13:03:27 +0000
Message-ID: <216864.c1445116439@nixpkgs.nixlore.dev>
In-Reply-To: <216864@nixpkgs.nixlore.dev>
References: <216864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216864#issuecomment-1445116439
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I'll just keep it simple and enable the debug build only on Linux.

> I don't even see a need for the wrapper. You could add a hook in nix-support into `root.debug` to set NIX_DEBUG_INFO_DIRS.

How do I add hooks to a specific output?

BTW, loading the debug information causes the stack trace to take ~25s to show on my laptop (when testing with `TFile::Open("nonexistence.root")->GetName()`). It would be better to keep it optional.
