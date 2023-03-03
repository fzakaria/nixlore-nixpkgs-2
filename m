From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: (re-)disable introspection if no emulator
Date: Fri, 03 Mar 2023 16:45:54 +0000
Message-ID: <219155.rc1124730288@nixpkgs.nixlore.dev>
In-Reply-To: <219155.patch.9144866bb796@nixpkgs.nixlore.dev>
References: <219155@nixpkgs.nixlore.dev> <219155.patch.9144866bb796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219155#discussion_r1124730288
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libical/default.nix b/pkgs/development/libraries/libical/default.nix
> @@ -31,20 +33,24 @@ stdenv.mkDerivation rec {
>    };
>  
>    strictDeps = true;
> +
> +  depsBuildBuild = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
> +    # provides ical-glib-src-generator that runs during build
> +    libical

why move it to depsBuildBuild
