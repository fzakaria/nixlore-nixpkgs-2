From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.update-nix-fetchgit: fix with hnix 0.13
Date: Mon, 17 May 2021 18:09:13 +0000
Message-ID: <123354.rc633749147@nixpkgs.nixlore.dev>
In-Reply-To: <123354.patch.df1bb715be8a@nixpkgs.nixlore.dev>
References: <123354@nixpkgs.nixlore.dev> <123354.patch.df1bb715be8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123354#discussion_r633749147
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1408,6 +1408,15 @@ self: super: {
> [...]
>        # PR pending https://github.com/expipiplus1/update-nix-fetchgit/pull/60
>        doCheck = false;
> +
> +      patches = [
> +        # 2021-05-17 compile with hnix >= 0.13
> +        # https://github.com/expipiplus1/update-nix-fetchgit/pull/64
> +        (pkgs.fetchpatch {
> +          url = "https://github.com/expipiplus1/update-nix-fetchgit/pull/64/commits/bc28c8b26c38093aa950574802012c0cd8447ce8.patch";

This is dangerous: From my experience you should use the url without referencing the pull request because that link will 404 e.g. when someone rebases the PR and the commit disappears.
```suggestion
          url = "https://github.com/expipiplus1/update-nix-fetchgit/commit/bc28c8b26c38093aa950574802012c0cd8447ce8.patch";
```
