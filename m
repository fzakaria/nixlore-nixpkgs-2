From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Thu, 09 Nov 2023 10:27:47 +0000
Message-ID: <256230.c1803564924@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#issuecomment-1803564924
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense.
This makes me wonder if we should get rid of ``makeImpureTest`` and/or merge it's wanted functions into this more generalized PR?
Having both risks the same problem C++ faces with it's multiple paradigms. ``makeImpureTest`` AFAIK isn't really used by any CI yet and there's only a couple packages in nixpkgs that actually use it.
For development, we're not running it on the CI anyway so if we can pass the system features we need in the derivation and just let nix take care of it, that would be ideal vs having to invoke the script and then manually executing it.
At least, with my limited knowledge that should be how it works. If not it should be trivial to just ignore ``makeImpureTest`` and manually specify the impure deps, or have a user-facing (developer) script to output the same commands the CI that picks up on the derivation's ``requiredSystemFeatures``.
In short, I think we can get rid of ``makeImpureTest`` and generalize this PR.
