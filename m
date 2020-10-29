From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: fix building on darwin
Date: Thu, 29 Oct 2020 23:06:55 +0000
Message-ID: <102059.rc514617449@nixpkgs.nixlore.dev>
In-Reply-To: <102059.patch.f195c8f7ace3@nixpkgs.nixlore.dev>
References: <102059@nixpkgs.nixlore.dev> <102059.patch.f195c8f7ace3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102059#discussion_r514617449
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
> @@ -39,6 +39,7 @@ in stdenv.mkDerivation rec {
>  
>    mesonFlags = [
>      "-Dgtk_doc=${if stdenv.isDarwin then "false" else "true"}"
> +    "-Dxft=${if stdenv.isDarwin then "disabled" else "enabled"}"
>      "-Dlibthai=disabled" # Not packaged in Nixpkgs
>    ];

to avoid mass linux rebuilds
also maybe a comment as to why this is needed
```suggestion
    "-Dgtk_doc=${if stdenv.isDarwin then "false" else "true"}"
    "-Dxft=${if stdenv.isDarwin then "disabled" else "enabled"}"
    "-Dlibthai=disabled" # Not packaged in Nixpkgs
  ] ++ lib.optionals stdenv.isDarwin [
    "-Dxft=disabled"  # only works with x11
  ];
```
