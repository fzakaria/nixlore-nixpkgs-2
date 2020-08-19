From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Wed, 19 Aug 2020 12:04:48 +0000
Message-ID: <95412.rc472977274@nixpkgs.nixlore.dev>
In-Reply-To: <95412.rc471446478@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev> <95412.rc471446478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#discussion_r472977274
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/appmenu-gtk-module/default.nix b/pkgs/applications/misc/appmenu-gtk-module/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      url = "https://raw.githubusercontent.com/archlinux/svntogit-community/packages/appmenu-gtk-module/trunk/80-appmenu-gtk-module";
> +      sha256 = "1g4zjqnr89achb8k97j26f0dl8wy7afm4dbdmmq60mdqlx76q02c";
> +};
> +in
> +stdenv.mkDerivation {
> +  pname = "appmenu-gtk-module";
> +  version = "0.7.3.2";
> +  src = fetchFromGitLab {

I had to make a local patch as the working directory while building differs from the patch due to "sourceRoot".
Now I get this error:

> Building documentation for appmenu-gtk-parser
> ERROR: Error in gtkdoc helper script:
> 
> ERROR: ['/nix/store/7fwa4h2h7f52a1s6mrxpkl7dd00idiss-gtk-doc-1.32/bin/gtkdoc-mkhtml', '--path=/build/source/subprojects/appmenu-gtk-module/docs:/build/source/subprojects/appmenu-gtk-module/build/docs', 'appmenu-gtk-parser', '..//build/source/subprojects/appmenu-gtk-module/build/docs/appmenu-gtk-parser-docs.sgml'] failed with status 5
> I/O error : Attempt to load network entity http://docbook.sourceforge.net/release/xsl/current/html/chunk.xsl
> warning: failed to load external entity "http://docbook.sourceforge.net/release/xsl/current/html/chunk.xsl"
> compilation error: file /nix/store/7fwa4h2h7f52a1s6mrxpkl7dd00idiss-gtk-doc-1.32/share/gtk-doc/data/gtk-doc.xsl line 11 element import
> xsl:import : unable to load http://docbook.sourceforge.net/release/xsl/current/html/chunk.xsl

I find this strange as I'm able to download the file via Firefox to it seems to be up.
