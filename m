From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rset: init at 2.1
Date: Thu, 29 Apr 2021 02:54:19 +0000
Message-ID: <120595.rc622699680@nixpkgs.nixlore.dev>
In-Reply-To: <120595.patch.e17b57ad75fb@nixpkgs.nixlore.dev>
References: <120595@nixpkgs.nixlore.dev> <120595.patch.e17b57ad75fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120595#discussion_r622699680
X-GitHub-Login: SuperSandro2000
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

Can we also just replace the bare binary names or does this cause issues?
