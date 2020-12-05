From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build darwin packages depending on SkyLight private framework on Big Sur
Date: Sat, 05 Dec 2020 13:20:54 +0000
Message-ID: <105964.c739250347@nixpkgs.nixlore.dev>
In-Reply-To: <105964@nixpkgs.nixlore.dev>
References: <105964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105964#issuecomment-739250347
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual libraries of frameworks are no longer present on macOS 11.0 so linking against `/System/Library` directly doesn't work anymore. As a replacement tbd metadata files are used for linking now, you can find the definitions we generated for 10.12 here https://github.com/NixOS/darwin-stubs.

I suspect that either this is a framework not present on 10.12, which means we don't have a stub for it. Or it's not included in the generation scripts (see https://github.com/NixOS/darwin-stubs/pull/2).
