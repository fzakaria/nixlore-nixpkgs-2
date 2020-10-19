From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq: also install ocaml and findlib
Date: Mon, 19 Oct 2020 12:50:20 +0000
Message-ID: <101058.rc507719503@nixpkgs.nixlore.dev>
In-Reply-To: <101058.patch.dae6d1b47943@nixpkgs.nixlore.dev>
References: <101058@nixpkgs.nixlore.dev> <101058.patch.dae6d1b47943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101058#discussion_r507719503
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -109,15 +109,18 @@ self = stdenv.mkDerivation {
> [...]
>       then [ ocamlPackages.lablgtk3-sourceview3 glib gnome3.defaultIconTheme wrapGAppsHook ]
>       else [ ocamlPackages.lablgtk ]);
>  
> -  propagatedBuildInputs = stdenv.lib.optional (versionAtLeast "8.12") ocamlPackages.num;
> +  propagatedBuildInputs = [ ocamlPackages.ocaml ocamlPackages.findlib ]
> +    ++ stdenv.lib.optional (versionAtLeast "8.12") ocamlPackages.num;
> +
> +  propagatedUserEnvPkgs = [ ocamlPackages.ocaml ocamlPackages.findlib ];

Where is this attribute documented? What’s the relation to `propagatedBuildInputs`? Why is its value different?
