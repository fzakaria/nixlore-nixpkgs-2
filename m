From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Mon, 18 Mar 2024 14:30:06 +0000
Message-ID: <178717.c2004073718@nixpkgs.nixlore.dev>
In-Reply-To: <178717@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#issuecomment-2004073718
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Nix, we have a default relation we refer to when talking about "the" closure, which is the relation of references, so I think the name `writeClosure` is fine.

> I suppose "References" is a more explicit reference (jaja) to the the GC and dependency detection: you "writeReferencesToFile" to retain a runtime dependency on something you've seen at build time

For this use case, taking the direct references is sufficient. The GC knows that the whole closure is reachable from that starting set.
"Direct" is implied when talking about [references](https://nixos.org/manual/nix/stable/glossary.html?highlight=reference#gloss-reference), but I've had to use that term when I added `writeDirectReferencesToFile`, to make it distinct from the somewhat badly named `writeReferencesToFile`.
