From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] writeTextFile: support `preInstall`, `postInstall`, `doInstallCheck`, and `installCheckPhase` attributes via `derivationArgs`
Date: Thu, 30 Nov 2023 11:33:28 +0000
Message-ID: <243023.c1833591751@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023#issuecomment-1833591751
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a little bit weird that the `postBuild` script is dealing with `$out`, which is in `/nix/store`.  That's very contrary to how the generic builder works.

What do you think about using `postInstall` instead?

If there are checks that need to run *after* the postprocessing step, they would go in `installCheckPhase`.  So you'd have to add that as an extra parameter.  But then everything would work the same way as the standard builder and we won't have to memorize special exceptions like "`postBuild` deals with `$NIX_BUILD_TOP`, except for `writeTextFile` which is different".

Sorry this review is kind of dragging on and on.  Stuff like this is hard to change once it's exposed to code outside nixpkgs so it pays to get it right the first time.  Thanks for being patient.
