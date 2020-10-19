From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq: also install ocaml and findlib
Date: Mon, 19 Oct 2020 12:56:00 +0000
Message-ID: <101058.rc507723168@nixpkgs.nixlore.dev>
In-Reply-To: <101058.rc507719503@nixpkgs.nixlore.dev>
References: <101058@nixpkgs.nixlore.dev> <101058.rc507719503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101058#discussion_r507723168
X-GitHub-Login: Zimmi48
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

I didn't know about this attribute, it is a suggestion from @dtzWill in #34657. I also needed to extend `propagatedBuildInput` to resolve the issue inside a `nix-shell -p coq` and not just when people install Coq. I don't know if there will be limitations due to `num` not being installed but it is well known that Nix-installed libraries do not work outside a `nix-shell` anyway, so there is really no reason to include `num` in `propagatedUserEnvPkgs`.
