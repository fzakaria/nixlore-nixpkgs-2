From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docs: Update javascript sections with examples and tips
Date: Tue, 24 Aug 2021 15:58:51 +0000
Message-ID: <135573.rc694989673@nixpkgs.nixlore.dev>
In-Reply-To: <135573.patch.e2454eb9bff9@nixpkgs.nixlore.dev>
References: <135573@nixpkgs.nixlore.dev> <135573.patch.e2454eb9bff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135573#discussion_r694989673
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -178,17 +195,53 @@ configurePhase = "ln -s $node_modules node_modules";
> [...]
> +
> +To fix this we will specify different versions of build inputs to use, as well as some post install steps to get the software built the way we want:
> +
> +```nix
> +mkYarnPackage rec {
> +  pkgConfig = {
> +    node-sass = {
> +      buildInputs = with final;[ python libsass pkgconfig ];

```suggestion
      buildInputs = with final;[ python libsass pkg-config ];
```
pkgs.pkgconfig has been removed (aliased)
