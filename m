From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xorg: improve splicing situtation
Date: Mon, 07 Nov 2022 18:53:42 +0000
Message-ID: <199912.rc1015786281@nixpkgs.nixlore.dev>
In-Reply-To: <199912.rc1015500200@nixpkgs.nixlore.dev>
References: <199912@nixpkgs.nixlore.dev> <199912.rc1015500200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199912#discussion_r1015786281
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
> @@ -192,6 +192,7 @@
>      if ($isFont) {
>          push @requires, "fontutil";
>          push @{$extraAttrs{$pkg}}, "configureFlags = [ \"--with-fontrootdir=\$(out)/lib/X11/fonts\" ];";
> +        push @{$extraAttrs{$pkg}}, "postPatch = ''substituteInPlace configure --replace 'MAPFILES_PATH=`pkg-config' 'MAPFILES_PATH=`\$PKG_CONFIG' '';";

it can be made multiline but it'll look worse indenting wise
