From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adding vscoq language server
Date: Tue, 26 Sep 2023 12:07:06 +0000
Message-ID: <256515.rc1337105351@nixpkgs.nixlore.dev>
In-Reply-To: <256515.patch.bca341baba58@nixpkgs.nixlore.dev>
References: <256515@nixpkgs.nixlore.dev> <256515.patch.bca341baba58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256515#discussion_r1337105351
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/vscoq-language-server/default.nix b/pkgs/development/coq-modules/vscoq-language-server/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +in
> +ocamlPackages.buildDunePackage {
> +  duneVersion = "3";
> +  pname = "vscoq-language-server";
> +  inherit (fetched) version;
> +  src = "${fetched.src}/language-server";
> +  buildInputs =
> +    [ coq bash hostname python3 time dune_3 glib gnome.adwaita-icon-theme

```suggestion
    [ coq bash hostname python3 time glib gnome.adwaita-icon-theme
```
