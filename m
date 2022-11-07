From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspellDicts.is, aspellDicts.nb: fix build on darwin
Date: Mon, 07 Nov 2022 10:12:23 +0000
Message-ID: <199400.rc1015234739@nixpkgs.nixlore.dev>
In-Reply-To: <199400.patch.3a0c2ef6497d@nixpkgs.nixlore.dev>
References: <199400@nixpkgs.nixlore.dev> <199400.patch.3a0c2ef6497d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199400#discussion_r1015234739
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
> @@ -105,6 +105,26 @@ let
>          homepage = "http://ftp.gnu.org/gnu/aspell/dict/0index.html";
>        } // (args.meta or {});
>  
> +    } // lib.optionalAttrs (stdenv.isDarwin && elem language [ "is" "nb" ]) {
> +      # tar: Cannot open: Illegal byte sequence

Perhaps we can run tar with some locale env var instead?
