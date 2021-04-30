From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rset: init at 2.1
Date: Fri, 30 Apr 2021 22:39:09 +0000
Message-ID: <120595.rc624266074@nixpkgs.nixlore.dev>
In-Reply-To: <120595.rc622699680@nixpkgs.nixlore.dev>
References: <120595@nixpkgs.nixlore.dev> <120595.rc622699680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120595#discussion_r624266074
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/rset/default.nix b/pkgs/tools/admin/rset/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  patches = [ ./paths.patch ];
> +
> +  postPatch = ''
> +    substituteInPlace rset.c \
> +      --replace @ssh@       ${openssh}/bin/ssh \
> +      --replace @miniquark@ $out/bin/miniquark \
> +      --replace @rinstall@  $out/bin/rinstall \
> +      --replace @rsub@      $out/bin/rsub

It would be easy to over-replace, and there are cases like this where we need to patch anyway:

https://github.com/NixOS/nixpkgs/pull/120595/files#diff-00160293b5e7505f1d8a5f2bfd51a9d22acaceb39e66e785996f4342e4e3fdcdR104

I think, at that point, might as well patch the other binary names so they can be safely, selectively replaced.
