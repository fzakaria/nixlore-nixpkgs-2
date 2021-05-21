From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdk-pixbuf: support cross-compilation by disabling introspection and gtk_doc
Date: Fri, 21 May 2021 22:02:28 +0000
Message-ID: <123927.rc637256550@nixpkgs.nixlore.dev>
In-Reply-To: <123927.rc637254802@nixpkgs.nixlore.dev>
References: <123927@nixpkgs.nixlore.dev> <123927.rc637254802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123927#discussion_r637256550
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
> @@ -17,16 +17,20 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "gdk-pixbuf";
>    version = "2.42.6";
>  
> -  outputs = [ "out" "dev" "man" "devdoc" "installedTests" ];
> +  outputs = [ "out" "dev" "man" ]
> +    ++ lib.optional withGtkDoc "devdoc"
> +    ++ lib.optional (stdenv.buildPlatform == stdenv.hostPlatform) "installedTests";

I think they're not built when cross-compiling? Will take a look, but I think I got errors that the 'installedTests' output was not created.
