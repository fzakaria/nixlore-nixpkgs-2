From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.glualint: init at 1.24.1
Date: Tue, 21 Mar 2023 14:34:42 +0000
Message-ID: <222356.rc1143488317@nixpkgs.nixlore.dev>
In-Reply-To: <222356.patch.4cd89d210706@nixpkgs.nixlore.dev>
References: <222356@nixpkgs.nixlore.dev> <222356.patch.4cd89d210706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222356#discussion_r1143488317
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glualint/default.nix b/pkgs/development/tools/glualint/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    uuagc
> +    uuagc-cabal
> +    deepseq
> +
> +    # Require haskellPackages' uuagc and uuagc-cabal specifically
> +    # Otherwise compilation with ghcjs will fuck up.
> +    pkgs.haskellPackages.uuagc
> +    pkgs.haskellPackages.uuagc-cabal

When using the correct `callPackage` (i.e. `haskellPackages`') this is not necessary at all.

```suggestion
```
