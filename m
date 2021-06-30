From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Coq: adapt for upcoming 8.14
Date: Wed, 30 Jun 2021 07:34:31 +0000
Message-ID: <128603.rc661205835@nixpkgs.nixlore.dev>
In-Reply-To: <128603.patch.afcb6989f9c5@nixpkgs.nixlore.dev>
References: <128603@nixpkgs.nixlore.dev> <128603.patch.afcb6989f9c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128603#discussion_r661205835
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -129,14 +129,15 @@ self = stdenv.mkDerivation {
>      ++ optionals buildIde
>        (if versionAtLeast "8.10"
>         then [ ocamlPackages.lablgtk3-sourceview3 glib gnome.adwaita-icon-theme wrapGAppsHook ]
> -       else [ ocamlPackages.lablgtk ]);
> +       else [ ocamlPackages.lablgtk ])
> +    ++ optional (versionAtLeast "8.14") [ ocamlPackages.dune_2 ]

Should have been `optional (versionAtLeast "8.14") ocamlPackages.dune_2`
