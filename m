From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.buildDhallUrl: add function for easily building dhall remote imports
Date: Mon, 01 Nov 2021 04:35:24 +0000
Message-ID: <142825.rc739951439@nixpkgs.nixlore.dev>
In-Reply-To: <142825.rc739224767@nixpkgs.nixlore.dev>
References: <142825@nixpkgs.nixlore.dev> <142825.rc739224767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142825#discussion_r739951439
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dhall/build-dhall-url.nix b/pkgs/development/interpreters/dhall/build-dhall-url.nix
> @@ -0,0 +1,98 @@
> [...]
> +        outputHashAlgo = null;
> +        outputHash = hash;
> +        name = baseNameOf url;
> +        nativeBuildInputs = [ cacert ];
> +      }
> +      ''
> +        echo "${url} ${dhall-hash}" > in-dhall-file
> +        ${dhall}/bin/dhall --alpha --plain --file in-dhall-file | ${dhallNoHTTP}/bin/dhall encode > $out

I agree that adding `dhall` to `nativeBuildInputs` is probably a good idea.  I imagine it would be more correct for the cross-compilation case.

But then we'd probably have to explicitly pull `dhallNoHTTP` from `pkgsBuildHost`.  And I imagine it still wouldn't get you very far, since `buildDhallPackage` doesn't have this change.

My suggestion would be to consider this out-of-scope for this PR, and send a follow-up PR fixing this in all the dhall-related functions.
