From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: 544 -> 549
Date: Thu, 19 Oct 2023 14:54:36 +0000
Message-ID: <259249.c1771158897@nixpkgs.nixlore.dev>
In-Reply-To: <259249@nixpkgs.nixlore.dev>
References: <259249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259249#issuecomment-1771158897
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both the server and client runs fine.

The docs seem to be put in `$doc/share/doc/` and not i.e. `$doc/share/doc/hydrus`, and they are numerous.
This could spell trouble in a FHS environment. Most FHS builders ignore conflicts in `/share`, but it's still poor hygene.
Could you please fix this?

Edit: it seems `runHook preCheck` and `runHook postCheck` are not present in `checkPhase`, could this be fixed?

Result of `nixpkgs-review pr 259249` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- hydrus
- hydrus.doc
