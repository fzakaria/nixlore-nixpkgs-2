From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.trakt: init at 1.0, coqPackages.smtcoq: init at itp22
Date: Sat, 05 Mar 2022 21:47:51 +0000
Message-ID: <162265.rc820151229@nixpkgs.nixlore.dev>
In-Reply-To: <162265.patch.a1244414d524@nixpkgs.nixlore.dev>
References: <162265@nixpkgs.nixlore.dev> <162265.patch.a1244414d524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162265#discussion_r820151229
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/smtcoq/default.nix b/pkgs/development/coq-modules/smtcoq/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +with lib;
> +
> +mkCoqDerivation {
> +  pname = "smtcoq";
> +  owner = "smtcoq";
> +
> +  release."itp22".rev    = "1d60d37558d85a4bfd794220ec48849982bdc979";
> +  release."itp22".sha256 = "sha256-CdPfgDfeJy8Q6ZlQeVCSR/x8ZlJ2kSEF6F5UnAespnQ=";

```suggestion
  release."itp22" = {
    rev    = "1d60d37558d85a4bfd794220ec48849982bdc979";
    sha256 = "sha256-CdPfgDfeJy8Q6ZlQeVCSR/x8ZlJ2kSEF6F5UnAespnQ=";
  };
```
If `"itp22"` changes it won't have to be updated twice.
