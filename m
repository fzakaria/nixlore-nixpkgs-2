From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad-unstable: 2023-04-14 -> 2023-06-24
Date: Sun, 25 Jun 2023 04:27:47 +0000
Message-ID: <232600.rc1241026207@nixpkgs.nixlore.dev>
In-Reply-To: <232600.patch.ad19566aca36@nixpkgs.nixlore.dev>
References: <232600@nixpkgs.nixlore.dev> <232600.patch.ad19566aca36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232600#discussion_r1241026207
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -165,10 +164,23 @@ stdenv.mkDerivation rec {
>    ++ optional (withNgspice) libngspice
>    ++ optional (debug) valgrind;
>  
> +  # some ngspice tests attempt to write to $HOME/.cache/
> +  XDG_CACHE_HOME = "$TMP";
> +  # failing tests still attempt to create $HOME though
> +  # and the CLI tests seem to also use $HOME...
> +  HOME = "$TMP";

Is it sufficient to set just `HOME`, given the comment about tests attempting to write to `$HOME` and `$HOME/.cache/`?
