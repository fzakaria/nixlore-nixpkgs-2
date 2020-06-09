From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: 0.9 -> 0.11
Date: Tue, 09 Jun 2020 14:37:58 +0000
Message-ID: <89927.rc437474328@nixpkgs.nixlore.dev>
In-Reply-To: <89927.patch.d020ee07cda3@nixpkgs.nixlore.dev>
References: <89927@nixpkgs.nixlore.dev> <89927.patch.d020ee07cda3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89927#discussion_r437474328
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
> @@ -1,16 +1,17 @@
> [...]
> +    sha256 = "16ms3ijcihb88j3x6cl8cbvhia72afmfcphczb9cfwr0gbc22chx";
>    };
>  
>    setupHook = [ ./setup-hook.sh ];
>  
> -  doCheck = false; # fails 8 out of 24 tests, problems when loading libc.so.6
> +  # fails 8 out of 24 tests, problems when loading libc.so.6
> +  doCheck = stdenv.name == "stdenv-linux" || stdenv.name == "stdenv-darwin";

I'm just curious and it doesn't really matter: why `stdenv.name` instead of the usual `stdenv.isLinux` and `stdenv.isDarwin`?
