From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Coq: adapt for upcoming 8.14
Date: Tue, 29 Jun 2021 09:17:00 +0000
Message-ID: <128603.rc660434010@nixpkgs.nixlore.dev>
In-Reply-To: <128603.patch.afcb6989f9c5@nixpkgs.nixlore.dev>
References: <128603@nixpkgs.nixlore.dev> <128603.patch.afcb6989f9c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128603#discussion_r660434010
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -129,14 +129,14 @@ self = stdenv.mkDerivation {
>      ++ optionals buildIde
>        (if versionAtLeast "8.10"
>         then [ ocamlPackages.lablgtk3-sourceview3 glib gnome.adwaita-icon-theme wrapGAppsHook ]
> -       else [ ocamlPackages.lablgtk ]);
> +       else [ ocamlPackages.lablgtk ])
> +    ++ optional (versionAtLeast "8.14") [ ocamlPackages.dune_2 ];

Please move the semicolon to the next line.
