From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Thu, 08 Dec 2022 00:27:39 +0000
Message-ID: <175649.c1341797921@nixpkgs.nixlore.dev>
In-Reply-To: <175649@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#issuecomment-1341797921
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is the env stuff required for structuredAttrs? I am not sure if we should expand the scope with that too much. Just having it as optional feature and not using it would be enough IMO, no?
> 
> it appears that when structuredAttrs true then no variables will be exported and instead they will all be local variables

also i want to mention that we could maybe preserve this behaviour by doing `set -a` before sourcing .attrs.sh

>     Each variable or function that is created or modified is given the export attribute and marked for export to the environment of subsequent commands.

but we can decide if we want to do that in a separate PR because surely there's a reason why they're not being exported currently
