From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Agda: Fix haskell version 2.6.1
Date: Fri, 12 Jun 2020 11:51:14 +0000
Message-ID: <90143.c643229759@nixpkgs.nixlore.dev>
In-Reply-To: <90143@nixpkgs.nixlore.dev>
References: <90143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90143#issuecomment-643229759
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure I understand, if Agda has hydraPlatforms = [] then surely that isn't being fixed in cabal2nix.

I believe that `cabal2nix` is the codebase that has the logic that sets `hydraPlatforms` to `[]` if the license is `OtherLicense`.

> I had a look, it seems to use a custom license and has OtherLicense in its cabal file

I believe the correct solution here is to add the license to the list of known licenses here in nixpkgs, and then send a PR to `cabal2nix` that adds a special case to to the `Agda` package to use that license.
