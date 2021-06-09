From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: writeShellScript rejects valid scripts that use extglob
Date: Wed, 09 Jun 2021 18:11:10 +0000
Message-ID: <126344.c857932653@nixpkgs.nixlore.dev>
In-Reply-To: <126344@nixpkgs.nixlore.dev>
References: <126344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126344#issuecomment-857932653
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just added `writeShellScript` for completeness, and more or less just copied whatever else was needed/done in that file.

My 2c is that this seems like a valid problem and I'm not sure what would be a good solution regarding the interface.

Looking at the code I guess you could just override the `checkPhase`?

Arguably it's a "trivial builder" (it's in `trivial-builders.nix`), so maybe adding complexity to it doesn't make sense, but then there's stuff like `writeTextFile` that does take an argument set.

Changing the `writeShellScript` interface might not make sense, but it would require refactoring if it does.
The main attractiveness of that interface is the convenience of just passing the name and script contents, I think?

I think I would try the override?
