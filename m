From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hashlink: add x86_64-darwin compatibility
Date: Sat, 01 Oct 2022 21:25:35 +0000
Message-ID: <193580.rc985146446@nixpkgs.nixlore.dev>
In-Reply-To: <193580.patch.1dba30800f9c@nixpkgs.nixlore.dev>
References: <193580@nixpkgs.nixlore.dev> <193580.patch.1dba30800f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193580#discussion_r985146446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/hashlink/default.nix b/pkgs/development/interpreters/hashlink/default.nix
> @@ -43,11 +43,16 @@ stdenv.mkDerivation rec {
>      sqlite
>    ];
>  
> +  nativeBuildInputs = [ getconf ];
> +
> +  postFixup = lib.optionalString stdenv.isDarwin ''
> +    install_name_tool -change libhl.dylib $out/lib/libhl.dylib $out/bin/hl
> +  '';

```suggestion
  '';

```
