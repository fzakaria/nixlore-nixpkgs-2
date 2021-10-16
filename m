From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker: patch failing test due to float comparison
Date: Sat, 16 Oct 2021 17:14:00 +0000
Message-ID: <141796.rc730288964@nixpkgs.nixlore.dev>
In-Reply-To: <141796.rc730286224@nixpkgs.nixlore.dev>
References: <141796@nixpkgs.nixlore.dev> <141796.rc730286224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141796#discussion_r730288964
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
> @@ -44,6 +45,13 @@ stdenv.mkDerivation rec {
>        src = ./fix-paths.patch;
>        inherit asciidoc;
>      })
> +  ] ++ lib.optionals (stdenv.hostPlatform.isi686) [

I don't think it will bit-rot, it won't apply on the next upstream tracker release and many nix contributors/maintainers depend on i686 build of tracker trough transitive dependencies like steam.
