From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Mon, 14 Dec 2020 13:12:26 +0000
Message-ID: <105877.rc542371991@nixpkgs.nixlore.dev>
In-Reply-To: <105877.rc542365347@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.rc542365347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r542371991
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -100,25 +112,14 @@ self = stdenv.mkDerivation {
> [...]
> +  nativeBuildInputs = [ pkgconfig ] ++ optional (!versionAtLeast "8.6") gnumake42;
> +  buildInputs = [ ncurses ] ++ ocamlBuildInputs
> +    ++ optional (!versionAtLeast "8.12") ocamlPackages.num
> +    ++ optionals buildIde
> +      (if versionAtLeast "8.10"
> +       then [ ocamlPackages.lablgtk3-sourceview3 glib gnome3.defaultIconTheme wrapGAppsHook ]
> +       else [ ocamlPackages.lablgtk ]);
> +  propagatedBuildInputs = optional (versionAtLeast "8.12") ocamlPackages.num;

The doc is coming tomorrow, can we discuss this?
