From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jabref: 5.1 -> 5.3
Date: Fri, 20 Aug 2021 00:55:24 +0000
Message-ID: <134516.rc692583829@nixpkgs.nixlore.dev>
In-Reply-To: <134516.patch.f5e21352c743@nixpkgs.nixlore.dev>
References: <134516@nixpkgs.nixlore.dev> <134516.patch.f5e21352c743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134516#discussion_r692583829
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
> @@ -2,11 +2,13 @@
> [...]
>  stdenv.mkDerivation rec {
> -  version = "5.1";
> +  version = "5.3";
>    pname = "jabref";
>  
> -  src = fetchurl {
> -    url = "https://github.com/JabRef/jabref/releases/download/v${version}/JabRef-${version}-portable_linux.tar.gz";
> +  src = fetchFromGiHub {

You're changing the `src` from a builded version (`...portable_linux.tar.gz)` to source code and not adjusting the rest of the expression.

Either adapt the expression to build jabref from source or follow the existing pattern and just update `version` and `sha256`.
