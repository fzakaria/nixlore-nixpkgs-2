From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] archi: fix gtk errors
Date: Fri, 17 Mar 2023 16:07:12 +0000
Message-ID: <220080.rc1140427491@nixpkgs.nixlore.dev>
In-Reply-To: <220080.rc1130191489@nixpkgs.nixlore.dev>
References: <220080@nixpkgs.nixlore.dev> <220080.rc1130191489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220080#discussion_r1140427491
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

Can you give it a try? Changing LD_LIBRARY_PATH affects alls applications started within the program while patchelf is only for the program itself.
