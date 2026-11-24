From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable `config.strictDepsByDefault = true` by default
Date: Tue, 24 Nov 2026 16:53:48 +0000
Message-ID: <178468.c7138374356@nixpkgs.nixlore.dev>
In-Reply-To: <178468@nixpkgs.nixlore.dev>
References: <178468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178468#issuecomment-7138374356
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI we're 15 packages away from having `strictDeps = true` along the entire path of deriving `stdenv` (on x86_64-linux). it's a fun milestone to target, and it would _significantly_ reduce the rebuild count of applying `strictDepsByDefault = true`. ordered earliest -> last in the stdenv bootstrap path:

Since this is now in practice closely related to `structuredAttrsByDefault`: [this milestone has been reached some time ago](https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-5662302849).

> One baller (and breaking!) change is to make `runCommand` set it by default.

That would indeed be a huge (and scary) one that I might try to go for at some point.
In a similar vein I'd appreciate eyes on https://github.com/NixOS/nixpkgs/pull/498938 / https://github.com/NixOS/nixpkgs/pull/556579 , which are also widely used and could really use conversion.

> I have found that qt packages do not really like having strictDeps enabled. I tried using it and had to move some libraries from `buildInputs` to `nativeBuildInputs` which doesn't really make sense.

Maybe https://github.com/NixOS/nixpkgs/pull/550761 could help with this (revived PR but not actively worked on by me at the moment) - it would perhaps be a good place to fix common downstream issues. `strictDeps` have been enabled for the qt modules themselves via https://github.com/NixOS/nixpkgs/pull/582716 .
