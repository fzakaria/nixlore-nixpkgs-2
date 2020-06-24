From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.dockerTools.buildLayeredImage issues
Date: Wed, 24 Jun 2020 21:25:46 +0000
Message-ID: <91369.c649080892@nixpkgs.nixlore.dev>
In-Reply-To: <91369@nixpkgs.nixlore.dev>
References: <91369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91369#issuecomment-649080892
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is likely a regression introduced in https://github.com/NixOS/nixpkgs/commit/2dd94af18650aee1b53c9509832068b60c1b1225 (cc @roberth): `nix` is renamed to `__Nix__` but the code still tries to add `nix` to the tarball.

It would be relatively straightforward to fix this, but we have a parallel PR pending (#91084) which rewrites `buildLayeredImage` entirely, so I'd suggest a more efficient way forward in terms of testing effort might be to try the rewritten code for your use case, and try to get that merged soon. If you have pointers to the underlying Nix expr, I'd be happy to help confirm that it works with our rewrite.
