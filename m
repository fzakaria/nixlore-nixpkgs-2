From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: deprecate isNull
Date: Sun, 05 Mar 2023 21:45:21 +0000
Message-ID: <219747.rc1125739947@nixpkgs.nixlore.dev>
In-Reply-To: <219747.patch.d10e69c86bcd@nixpkgs.nixlore.dev>
References: <219747@nixpkgs.nixlore.dev> <219747.patch.d10e69c86bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219747#discussion_r1125739947
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/libgenerated.nix b/pkgs/applications/editors/emacs/elisp-packages/libgenerated.nix
> @@ -73,28 +73,28 @@ in {
> [...]
>        in
>        if hasSource then
>          lib.nameValuePair ename (
>            self.callPackage ({ melpaBuild, fetchurl, ... }@pkgargs:
>            melpaBuild {
>              inherit pname ename commit;
> -            version = if isNull version then "" else
> +            version = lib.optionalString (version != null)

this one won't even eval
