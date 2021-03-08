From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Mon, 08 Mar 2021 18:45:06 +0000
Message-ID: <104712.rc589661781@nixpkgs.nixlore.dev>
In-Reply-To: <104712.patch.0c0b84b48a64@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.patch.0c0b84b48a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r589661781
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/default.nix b/pkgs/tools/security/wordlists/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +        let p = callPackage datum.expressionPath parameters;
> +        in acc // { ${datum.name} = p; };
> +    in builtins.foldl' _packageWithLinkCommandFrom {} _wordlistData
> +  );
> +in let
> +  # Given an array of wordlist packages,
> +  # return an array of bash commands to create symlinks to the files shared by each package.
> +  allLinksCommandFor = wordlistPackages:

I think you could use [`symlinkJoin`](https://github.com/NixOS/nixpkgs/blob/6af93b840564dd307f92d237569bad947ebf25e2/pkgs/build-support/trivial-builders.nix#L282) here instead ([usage description](https://nixos.wiki/wiki/Nix_Cookbook#Wrapping_packages))

or alternatively, simply use `lndir`. This avoids the juggling with `x.passthru.shared`.
