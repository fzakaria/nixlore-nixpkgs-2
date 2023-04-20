From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pjsip: add tests and darwin compatiblity
Date: Thu, 20 Apr 2023 07:18:29 +0000
Message-ID: <224482.rc1172178460@nixpkgs.nixlore.dev>
In-Reply-To: <224482.rc1171931581@nixpkgs.nixlore.dev>
References: <224482@nixpkgs.nixlore.dev> <224482.rc1171931581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224482#discussion_r1172178460
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pjsip/default.nix b/pkgs/applications/networking/pjsip/default.nix
> @@ -98,11 +98,26 @@ stdenv.mkDerivation rec {
>          install_name_tool -id $lib "''${change_args[@]}" $lib
>        fi
>      done
> +
> +    # Rewrite library references for all executables.
> +    find "$out" -executable -type f | while read executable; do
> +      install_name_tool "''${change_args[@]}" "$executable"
> +    done

It is :+1: See line 73 `'' + lib.optionalString stdenv.isDarwin ''`
