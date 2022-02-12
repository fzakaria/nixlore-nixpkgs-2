From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archivebox: refactor and fix
Date: Sat, 12 Feb 2022 19:03:42 +0000
Message-ID: <158704.rc805193464@nixpkgs.nixlore.dev>
In-Reply-To: <158704.patch.fa756c83f3ab@nixpkgs.nixlore.dev>
References: <158704@nixpkgs.nixlore.dev> <158704.patch.fa756c83f3ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158704#discussion_r805193464
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/archivebox/default.nix b/pkgs/applications/misc/archivebox/default.nix
> @@ -1,42 +1,35 @@
> [...]
> -    version = "3.1.7";
> -    src = fetchPypi {
> -      inherit pname version;
> -      sha256 = "sha256-Ms55Lum2oMu+w0ASPiKayfdl3/jCpK6SR6FLK6OjZac=";
> +  python = python3.override {
> +    packageOverrides = self: super: {
> +      django = super.django_3.overridePythonAttrs (old: rec {
> +        pname = "django";

Sorry this was my mistake:
```suggestion
```
