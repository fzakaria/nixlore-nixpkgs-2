From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] archi: fix gtk errors
Date: Wed, 08 Mar 2023 23:24:21 +0000
Message-ID: <220080.rc1130191489@nixpkgs.nixlore.dev>
In-Reply-To: <220080.patch.aecc3a5fe18b@nixpkgs.nixlore.dev>
References: <220080@nixpkgs.nixlore.dev> <220080.patch.aecc3a5fe18b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220080#discussion_r1130191489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/archi/default.nix b/pkgs/tools/misc/archi/default.nix
> @@ -43,6 +46,7 @@ stdenv.mkDerivation rec {
>  
>          install -D -m755 Archi $out/libexec/Archi
>          makeWrapper $out/libexec/Archi $out/bin/Archi \
> +          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath ([ webkitgtk ])} \

Can we rather patchelf?
