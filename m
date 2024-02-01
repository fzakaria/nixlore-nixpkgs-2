From: "rtetley" <rtetley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adding vscoq language server
Date: Thu, 01 Feb 2024 07:10:50 +0000
Message-ID: <256515.rc1473893541@nixpkgs.nixlore.dev>
In-Reply-To: <256515.rc1473785653@nixpkgs.nixlore.dev>
References: <256515@nixpkgs.nixlore.dev> <256515.rc1473785653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256515#discussion_r1473893541
X-GitHub-Login: rtetley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/vscoq-language-server/default.nix b/pkgs/development/coq-modules/vscoq-language-server/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +in
> +ocamlPackages.buildDunePackage {
> +  pname = "vscoq-language-server";
> +  inherit (fetched) version;
> +  src = "${fetched.src}/language-server";
> +  buildInputs =
> +    [ coq glib gnome.adwaita-icon-theme wrapGAppsHook ] ++
> +    (with coq.ocamlPackages; [ findlib

On my machine if I don't specify coq.ocamlPackages vscoq-language-server does not build, it no longer finds coq-core.
