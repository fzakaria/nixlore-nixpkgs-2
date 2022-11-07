From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xorg: improve splicing situtation
Date: Mon, 07 Nov 2022 14:37:07 +0000
Message-ID: <199912.rc1015500200@nixpkgs.nixlore.dev>
In-Reply-To: <199912.patch.d6a9e82668d7@nixpkgs.nixlore.dev>
References: <199912@nixpkgs.nixlore.dev> <199912.patch.d6a9e82668d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199912#discussion_r1015500200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
> @@ -192,6 +192,7 @@
>      if ($isFont) {
>          push @requires, "fontutil";
>          push @{$extraAttrs{$pkg}}, "configureFlags = [ \"--with-fontrootdir=\$(out)/lib/X11/fonts\" ];";
> +        push @{$extraAttrs{$pkg}}, "postPatch = ''substituteInPlace configure --replace 'MAPFILES_PATH=`pkg-config' 'MAPFILES_PATH=`\$PKG_CONFIG' '';";

Can we make this multiline easiy or does this break the script?
