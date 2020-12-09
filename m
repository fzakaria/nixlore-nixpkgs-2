From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_coq=5F8=5F13:_init_at_8.13+=CE=B21?=
Date: Wed, 09 Dec 2020 20:44:57 +0000
Message-ID: <106427.rc539634352@nixpkgs.nixlore.dev>
In-Reply-To: <106427.patch.2077ece92c2d@nixpkgs.nixlore.dev>
References: <106427@nixpkgs.nixlore.dev> <106427.patch.2077ece92c2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106427#discussion_r539634352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -118,7 +119,12 @@ self = stdenv.mkDerivation {
>       then [ ocamlPackages.lablgtk3-sourceview3 glib gnome3.defaultIconTheme wrapGAppsHook ]
>       else [ ocamlPackages.lablgtk ]);
>  
> -  propagatedBuildInputs = stdenv.lib.optional (versionAtLeast "8.12") ocamlPackages.num;
> +  propagatedBuildInputs =
> +    if versionAtLeast "8.13"

Please us lib.optional instead of ``if a then [ b ] or []``.
