From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] archi: fix gtk errors
Date: Fri, 17 Mar 2023 22:37:41 +0000
Message-ID: <220080.rc1140778350@nixpkgs.nixlore.dev>
In-Reply-To: <220080.rc1130191489@nixpkgs.nixlore.dev>
References: <220080@nixpkgs.nixlore.dev> <220080.rc1130191489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220080#discussion_r1140778350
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

@SuperSandro2000 
i did, thus the question.
`patchelf` won't be enough, we'd have to patch some of the jar files.

Thinking of it - passing the library to it's childen might actually be the desired behavior - unless we patch third-party plugins too.
