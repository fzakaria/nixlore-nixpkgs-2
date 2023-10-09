From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutar: make reproducible by default
Date: Mon, 09 Oct 2023 11:49:05 +0000
Message-ID: <107251.rc1350200591@nixpkgs.nixlore.dev>
In-Reply-To: <107251.patch.1a574f9131c0@nixpkgs.nixlore.dev>
References: <107251@nixpkgs.nixlore.dev> <107251.patch.1a574f9131c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107251#discussion_r1350200591
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/gnutar/default.nix b/pkgs/tools/archivers/gnutar/default.nix
> @@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "info" ];
>  
> -  nativeBuildInputs = lib.optional stdenv.isDarwin autoreconfHook;
> +  nativeBuildInputs = [ makeWrapper ] ++ lib.optional stdenv.isDarwin autoreconfHook;

```suggestion
  nativeBuildInputs = [ 
    makeWrapper
  ] ++ lib.optionals stdenv.isDarwin [
    autoreconfHook
  ];
```
