From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] percona: add some tools and new versions
Date: Thu, 11 Nov 2021 14:09:31 +0000
Message-ID: <144578.rc747529902@nixpkgs.nixlore.dev>
In-Reply-To: <144578.patch.b75cd189fe9a@nixpkgs.nixlore.dev>
References: <144578@nixpkgs.nixlore.dev> <144578.patch.b75cd189fe9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144578#discussion_r747529902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/percona/5.6.x.nix b/pkgs/servers/sql/percona/5.6.x.nix
> @@ -38,11 +39,17 @@ stdenv.mkDerivation rec {
>    ];
>  
>    NIX_CFLAGS_COMPILE = [ "-Wno-error=address-of-packed-member" ];
> -  NIX_LDFLAGS = "-lgcc_s";
> +  NIX_LDFLAGS = lib.optionalString stdenv.isLinux "-lgcc_s";
>  
>    prePatch = ''

```suggestion
  postPatch = ''
```
