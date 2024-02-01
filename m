From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adding vscoq language server
Date: Thu, 01 Feb 2024 08:32:39 +0000
Message-ID: <256515.rc1474002707@nixpkgs.nixlore.dev>
In-Reply-To: <256515.rc1473785653@nixpkgs.nixlore.dev>
References: <256515@nixpkgs.nixlore.dev> <256515.rc1473785653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256515#discussion_r1474002707
X-GitHub-Login: vbgl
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

When `findlib` is in `nativeBuildInputs`, the `ocamlfind` tool runs & works fine on the host machine, but you cannot link against the `findlib.cmx` etc. libraries that are meant for the target machine. If you want to link against some libraries, you need them as `buildInputs` rather than `nativeBuildInputs`.
