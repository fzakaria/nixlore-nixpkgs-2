From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: Add ncurses dependencies on Linux
Date: Tue, 19 Oct 2021 15:34:21 +0000
Message-ID: <136227.rc731997041@nixpkgs.nixlore.dev>
In-Reply-To: <136227.patch.b481b80b9fb6@nixpkgs.nixlore.dev>
References: <136227@nixpkgs.nixlore.dev> <136227.patch.b481b80b9fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136227#discussion_r731997041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -30,18 +30,24 @@ rec {
> [...]
> +        popd
> +      done
>  
>        # The scanner doesn't pick up the runtime dependency in the jar.
>        # Manually add a reference where it will be found.
>        mkdir $out/nix-support
>        echo ${stdenv.cc.cc} > $out/nix-support/manual-runtime-dependencies
> +      echo ${ncurses5} >> $out/nix-support/manual-runtime-dependencies

Why do we need ncurses 5 and 6?
