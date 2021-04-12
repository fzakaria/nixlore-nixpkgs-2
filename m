From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: add option to change make command
Date: Mon, 12 Apr 2021 23:31:44 +0000
Message-ID: <118932.c818309337@nixpkgs.nixlore.dev>
In-Reply-To: <118932@nixpkgs.nixlore.dev>
References: <118932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118932#issuecomment-818309337
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, so we'd have to modify buildPhase to not add that flag if a custom make is in use, and then we'd probably also want to do something about it checking for GNUmakefile instead of BSDmakefile.

I think this is probably not a good idea after all.  It would be better to write a setup-hook for bmake that replaces the default buildPhase with a bmake-specific one.
