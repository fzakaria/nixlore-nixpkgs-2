From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Tue, 08 Mar 2022 11:34:36 +0000
Message-ID: <132617.rc821578231@nixpkgs.nixlore.dev>
In-Reply-To: <132617.patch.459771518d44@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev> <132617.patch.459771518d44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#discussion_r821578231
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/mkshellMinimal.section.md b/doc/builders/special/mkshellMinimal.section.md
> @@ -0,0 +1,38 @@
> [...]
> +## Usage {#sec-pkgs-mkShellMinimal-usage}
> +
> +```nix
> +let
> +  nixpkgs = import <nixpkgs> { };
> +in
> +with nixpkgs;
> +mkShellMinimal {

Can we remove this super-broad use of `with` from the doc? It doesn't seem to add anything over

```suggestion
pkgs.mkShellMinimal {
```
