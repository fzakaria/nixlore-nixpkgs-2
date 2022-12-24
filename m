From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcron: 1.0.6 -> 1.2.1
Date: Sat, 24 Dec 2022 21:43:41 +0000
Message-ID: <206300.rc1056875640@nixpkgs.nixlore.dev>
In-Reply-To: <206300.patch.7419fd2929c6@nixpkgs.nixlore.dev>
References: <206300@nixpkgs.nixlore.dev> <206300.patch.7419fd2929c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206300#discussion_r1056875640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/mcron/default.nix b/pkgs/tools/system/mcron/default.nix
> @@ -1,22 +1,21 @@
> [...]
>    # don't attempt to chmod +s files in the nix store
>    postPatch = ''
> -    substituteInPlace makefile.in --replace "rwxs" "rwx"
> +    sed -E -i '/chmod u\+s/d' Makefile.in
>    '';
>  
> -  buildInputs = [ guile which ed libtool ];
> +  nativeBuildInputs = [ pkg-config guile ];

```suggestion
  nativeBuildInputs = [ pkg-config ];
```
not required in PATH
