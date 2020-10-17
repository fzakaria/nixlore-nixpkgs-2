From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update unstable version naming conventions
Date: Sat, 17 Oct 2020 16:03:07 +0000
Message-ID: <100833.c711035515@nixpkgs.nixlore.dev>
In-Reply-To: <100833@nixpkgs.nixlore.dev>
References: <100833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100833#issuecomment-711035515
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, the `nix-env` behaviour is intentional, see its manual page:

> **Flags**
> * `--lt`
>     Only upgrade a derivation to newer versions. This is the default.
> 
> * `--leq`
>     In addition to upgrading to newer versions, also “upgrade” to derivations that have the same version. Version are not a unique identification of a derivation, so there may be many derivations that have the same version. This flag may be useful to force “synchronisation” between the installed and available derivations.
> 
> * `--eq`
>     Only “upgrade” to derivations that have the same version. This may not seem very useful, but it actually is, e.g., when there is a new release of Nixpkgs and you want to replace installed applications with the same versions built against newer dependencies (to reduce the number of dependencies floating around on your system).
> 
> * `--always`
>     In addition to upgrading to newer versions, also “upgrade” to derivations that have the same or a lower version. I.e., derivations may actually be downgraded depending on what is available in the active Nix expression.
> 
> For the other flags, see `--install`.

Maybe we could make `--always` default, though.
