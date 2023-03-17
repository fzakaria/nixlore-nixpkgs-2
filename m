From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] archi: fix gtk errors
Date: Fri, 17 Mar 2023 00:00:22 +0000
Message-ID: <220080.rc1139466966@nixpkgs.nixlore.dev>
In-Reply-To: <220080.rc1130191489@nixpkgs.nixlore.dev>
References: <220080@nixpkgs.nixlore.dev> <220080.rc1130191489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220080#discussion_r1139466966
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/archi/default.nix b/pkgs/tools/misc/archi/default.nix
> @@ -43,6 +46,7 @@ stdenv.mkDerivation rec {
>  
>          install -D -m755 Archi $out/libexec/Archi
>          makeWrapper $out/libexec/Archi $out/bin/Archi \
> +          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath ([ webkitgtk ])} \

Thanks for the review!

Are you sure that patchelf is viable here?
This application is quite complex, i fear we'd have to change a lot.

Eclipse seems to solve it similairly (this package runs on the same platform):
https://github.com/NixOS/nixpkgs/blob/6c9e17080423bcba9f09ebbcd5ffc55e34af2449/pkgs/applications/editors/eclipse/build-eclipse.nix#L45
