From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 10 Jun 2024 13:29:03 +0000
Message-ID: <248547.c2158385817@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-2158385817
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> neither this patch nor the LD_AUDIT-based approaches seem to solve the LD_LIBRARY_PATH/DT_RUNPATH priority issue in its entirety: we should pursue and explore both.

As far as I can tell, for linux, it seems like the LD_AUDIT approach gives total control over loading order, including fallback methods. For example, it could re-implement the lookup logic (runpath/rpath/LD_library/system etc) but just with a patch on the fallback case. Is there an edgecase where this isn't sufficient @SomeoneSerge ?

### My PR Review / Thoughts

Ignoring feasibility for a moment, I would prefer the core problem be fixed with a separate package, rather than adding an option to GCC.

For example, given a shell.nix, add one package (an LD audit shim), and set LD_AUDIT to that shim. This would avoid rebuilds, cache busting, and (important to me) not add complexity to GCC in nixpkgs. Again, OP did everything right for this PR, IMO. That said, Nixpkgs maintaince is a huge burden, a lot of which comes from the philosophy of "well it works right now, and people are using it, so let's tack on one more patch/option". At some point there's too many tacked-on options.

Going back to feasibility, AFAIK it should be possible to have the LD audit approach support the same fallback path ENV var as this PR. But in addition, in the future, the LD audit approach could add per-binary lookups (similar to modifying the runpath, but without actually modifying the binary). For example, if a steam game cannot modify its own binary, but also does not want to affect the LD fallback of child processes, it could add itself to a env var mapping (bin-path to fallback-path mapping)

```sh
# using "/.." as a split-pattern
# newlines and comments added for clairty (would be removed in practice)
#  "/../=" as the map-assignment 
LD_TARGETED_FALLBACK="
$LD_TARGETED_FALLBACK

:/..:
/nix/store/1234-steamthing/bin/game1  # binary
:/../=: 
/nix/store/1234-gcc-thing/lib:/nix/store/1234-libpng/lib 
# ^ colon-separated LD fallback for this binary specifically

:/..: # next mapping
/nix/store/1234-steamthing/bin/game2  # binary
:/../=:
/nix/store/1234-gcc-thing/lib:/nix/store/1234-libpng/lib
"
```
Packages in nixpkgs (like the steam game) could also, in the future, individually add the LD audit shim as a runtime dependency. Which would be a nice way to gradually introduce this change into nixpkgs.

_

Since, at the moment, it seems to me like that is both more flexible and less intrusive, I'm in favor of that route over accepting this PR.
