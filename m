From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gi-docgen: make DevHelp and index.json ordered
Date: Sat, 10 Apr 2021 14:31:10 +0000
Message-ID: <118978.rc611051831@nixpkgs.nixlore.dev>
In-Reply-To: <118978.patch.37575e7ded75@nixpkgs.nixlore.dev>
References: <118978@nixpkgs.nixlore.dev> <118978.patch.37575e7ded75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118978#discussion_r611051831
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/gi-docgen/default.nix b/pkgs/development/tools/documentation/gi-docgen/default.nix
> @@ -61,6 +61,13 @@ python3.pkgs.buildPythonApplication rec {
>        url = "https://gitlab.gnome.org/jtojnar/gi-docgen/commit/08dcc31f62be1a5af9bd9f8f702f321f4b5cffde.patch";
>        sha256 = "vAT8s7zQ9zCoZWK+6PsxcD5/48ZAfIOl4RSNljRCGWQ=";
>      })
> +    # make DevHelp sections & index.json have stable ordering
> +    # already merged upstream, so patch can removed when we update
> +    # beyond 2021.2
> +    (fetchpatch {
> +      url = "https://gitlab.gnome.org/GNOME/gi-docgen/-/commit/cc21241d4386d4f78dbcb087fd9a92899935cb5c.diff";

```suggestion
      url = "https://gitlab.gnome.org/GNOME/gi-docgen/-/commit/cc21241d4386d4f78dbcb087fd9a92899935cb5c.patch";
```

this probably needs a hash update.
