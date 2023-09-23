From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: strip debug symbols from cgi-bin/
Date: Sat, 23 Sep 2023 07:44:23 +0000
Message-ID: <256832.rc1334938465@nixpkgs.nixlore.dev>
In-Reply-To: <256832.patch.3c555c6729c5@nixpkgs.nixlore.dev>
References: <256832@nixpkgs.nixlore.dev> <256832.patch.3c555c6729c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256832#discussion_r1334938465
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nut/default.nix b/pkgs/applications/misc/nut/default.nix
> @@ -57,6 +57,10 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  # Add `cgi-bin` to the default list to avoid pulling in whole
> +  # of `gcc` into build closure.
> +  stripDebugList = [ "cgi-bin" "lib" "lib32" "lib64" "libexec" "bin" "sbin" ];

Surprising that it overrides the default list

Maybe one day we should make that list additive only and then to exclude one of those directories stripEclude would be used https://github.com/NixOS/nixpkgs/pull/218783
