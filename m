From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS doesn't detect UID/GID collisions
Date: Thu, 11 Feb 2021 17:26:43 +0000
Message-ID: <112647.c777659880@nixpkgs.nixlore.dev>
In-Reply-To: <112647@nixpkgs.nixlore.dev>
References: <112647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112647#issuecomment-777659880
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like we're running a bit in circles here... :o
I thought my edits in https://github.com/NixOS/nixpkgs/issues/112647#issuecomment-776897039 would explain what could be done during the evaluation, build, or activation phase (but tbh only linking to the relevant source-code places was likely too lazy of me).

> I think the issue is that this can only be detected at run time

No, AFAIK this is only true for some cases that are hopefully pretty uncommon (useradd/groupadd, s. https://github.com/NixOS/nixpkgs/issues/112647#issuecomment-776897039).

> Failing on generation activation does not look like a good idea because then affecting a new user imperatively can make previous generation unbootable.

That's a good point. And additionally I assume that errors in activation scripts should never occur because that could put the system in an "unknown/undefined" state (if only some of the activation steps where executed).

> I guess the best way would be to disallow services without UID configuration.
> This way, the admin _must_ provide a UID for each service they configure.

Forcing everyone to manually assign all UIDs and GIDs sounds like a bad idea to me (though we could make this optional if that isn't already possible by e.g. setting/overriding the default UID/GID values). And it would still be error prone (currently collisions should only occur if the admin assigns a UID/GID that's already in use, so IMO there might be no or only very minor advantages depending on some implementation details).
