From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Fri, 22 Oct 2021 17:15:31 +0000
Message-ID: <126411.rc734716387@nixpkgs.nixlore.dev>
In-Reply-To: <126411.patch.4cabdf3bb8d4@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.patch.4cabdf3bb8d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r734716387
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/groonga/default.nix b/pkgs/servers/search/groonga/default.nix
> @@ -14,12 +15,19 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  preConfigure = ''
> +    rm version
> +    aclocal
> +  '';
> +
>    buildInputs = with lib;
> -     [ pkg-config mecab kytea libedit ]

Good catch.
