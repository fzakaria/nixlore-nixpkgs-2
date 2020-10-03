From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrbk: 0.29.1 -> 0.31.3
Date: Sat, 03 Oct 2020 19:50:58 +0000
Message-ID: <99303.rc499176884@nixpkgs.nixlore.dev>
In-Reply-To: <99303.patch.f28de9c95057@nixpkgs.nixlore.dev>
References: <99303@nixpkgs.nixlore.dev> <99303.patch.f28de9c95057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99303#discussion_r499176884
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/btrbk/default.nix b/pkgs/tools/backup/btrbk/default.nix
> @@ -36,11 +53,20 @@ stdenv.mkDerivation rec {
>    '';
>  
>    preFixup = ''
> -    wrapProgram $out/sbin/btrbk \
> +    wrapProgram $out/bin/btrbk \
>        --set PERL5LIB $PERL5LIB \
> +      --run 'export program_name=$0' \

Why was this necessary?
