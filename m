From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdk-pixbuf: support cross-compilation by disabling introspection and gtk_doc
Date: Fri, 21 May 2021 22:11:04 +0000
Message-ID: <123927.rc637259337@nixpkgs.nixlore.dev>
In-Reply-To: <123927.rc637254802@nixpkgs.nixlore.dev>
References: <123927@nixpkgs.nixlore.dev> <123927.rc637254802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123927#discussion_r637259337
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

error: builder for '/nix/store/q88gkc876abyx7jcvrnmb5ivdxbjb5hx-gdk-pixbuf-aarch64-unknown-linux-gnu-2.42.6.drv' failed to produce output path for output 'installedTests' at '/nix/store/q88gkc876abyx7jcvrnmb5ivdxbjb5hx-gdk-pixbuf-aarch64-unknown-linux-gnu-2.42.6.drv.chroot/nix/store/2nwmyxsr3al41xmhn4g0kpl5pf174m89-gdk-pixbuf-aarch64-unknown-linux-gnu-2.42.6-installedTests'

So I think it's correct to conditionally enable the installedTests output.
