From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Sun, 02 May 2021 07:15:25 +0000
Message-ID: <121391.rc624645489@nixpkgs.nixlore.dev>
In-Reply-To: <121391.patch.f3f84855e8fa@nixpkgs.nixlore.dev>
References: <121391@nixpkgs.nixlore.dev> <121391.patch.f3f84855e8fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121391#discussion_r624645489
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/update-stackage.sh b/maintainers/scripts/haskell/update-stackage.sh
> @@ -0,0 +1,51 @@
> [...]
> +    -e '/ jailbreak-cabal /d' \
> +    -e '/ json-autotype/d' \
> +    -e '/ language-nix /d' \
> +    -e '/ shake /d' \
> +    -e '/ ShellCheck /d' \
> +    -e '/ stack /d' \
> +    -e '/ weeder /d' \
> +    < "${tmpfile}.new" > "${tmpfile}"

Now that we're on Stackage Nightly, I imagine we can drop quite a few of these lines here, since these packages will generally also be the latest version on Hackage.  That is to say, the version of the package in Stackage Nightly should also be the latest version of the package on Hackage.

If the packages in Stackage Nightly are _not_ the latest version on Hackage, then the Stackage maintainers have probably done that for a good reason.  For instance, the packages aren't compatible and don't compile together.

Although this is not something that should block this PR.  We can do this at some point in  the future.
