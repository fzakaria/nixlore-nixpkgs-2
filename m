From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Sun, 18 Jul 2021 06:30:39 +0000
Message-ID: <128749.c882006939@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-882006939
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To the rest of Nixpkgs, a recursive Nix `fetchNodeModules` appears and performs like any other single derivation. Thanks to recursive Nix, the expensive parts are moved into the sandbox, where it can run later, in parallel and remotely.

Ok. But it is not clear when we will be able to use this feature. So far a nix release is just pushed forward year by year by adding more experimental features. To me it seems we could add it with a checksum and when time comes we could switch over to recursive nix by dropping the need for a checksum.

> 
> Hercules CI has solved the user experience around import-from-derivation. It doesn't have such an evaluation bottleneck and it's clear when its evaluator is waiting for IFD. IFD is still sequential as of today, but that's not a problem in practice, unless you're building at the scale of Nixpkgs.

That's nice however hercules evaluation is still slower than both plain nix and hydra (which uses multiple threads).
