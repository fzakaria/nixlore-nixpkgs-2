From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.spacecookie: enable extra tests, install man pages
Date: Tue, 16 Mar 2021 23:24:24 +0000
Message-ID: <116560.rc595606979@nixpkgs.nixlore.dev>
In-Reply-To: <116560.patch.b8c710490cac@nixpkgs.nixlore.dev>
References: <116560@nixpkgs.nixlore.dev> <116560.patch.b8c710490cac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116560#discussion_r595606979
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1664,4 +1664,16 @@ self: super: {
> [...]
> +    # let testsuite discover the resulting binary
> +    preCheck = ''
> +      export SPACECOOKIE_TEST_BIN=./dist/build/spacecookie/spacecookie
> +    '' + (old.preCheck or "");
> +    # install man pages shipped in the sdist
> +    postInstall = ''
> +      install -Dm644 docs/man/*.1 -t "$out/share/man/man1"
> +      install -Dm644 docs/man/*.5 -t "$out/share/man/man5"

installManPage can be used here.
