From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps-mpi: Use a generic extraBuildInputs instead of withMpi
Date: Wed, 21 Jun 2023 05:12:13 +0000
Message-ID: <238771.rc1236287939@nixpkgs.nixlore.dev>
In-Reply-To: <238771.rc1235459961@nixpkgs.nixlore.dev>
References: <238771@nixpkgs.nixlore.dev> <238771.rc1235459961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238771#discussion_r1236287939
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/lammps/default.nix b/pkgs/applications/science/molecular-dynamics/lammps/default.nix
> @@ -35,6 +38,10 @@
>    SRD = true;
>    REAXFF = true;
>  }
> +# Extra cmakeFlags to add as "-D${attr}=${value}"
> +, extraCmakeFlags ? {}
> +# Extra `buildInputs` - meant for packages that require more inputs
> +, extraBuildInputs ? []

> Using `extraBuildInputs` is a bit of a paradigm shift, that is not widely used (but an interesting approach). Wouldn't it be better to have uniform solution?

What kind of a solution would you like to see? I mean, unifying which ideas?

> Yes, that would work. When mpi is in `propagatedBuildInputs` it would even work without special intervention.

We could also add `propagatedBuildInputs` as an argument to the expression... 

With a good message in `passthru.mpi = throw "...";` and a release notes entry, perhaps this is good enough for `nixos-unstable`?

TBH I feel very comfortable introducing breaking changes to the interface of this package, as it was very outdated no long ago, and I doubt there were many if any, users relying on the `passthru.mpi` interface.
