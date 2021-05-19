From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mark wayland broken on Darwin/Big Sur
Date: Wed, 19 May 2021 16:54:20 +0000
Message-ID: <123686.rc635422496@nixpkgs.nixlore.dev>
In-Reply-To: <123686.patch.6a97af4f8039@nixpkgs.nixlore.dev>
References: <123686@nixpkgs.nixlore.dev> <123686.patch.6a97af4f8039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123686#discussion_r635422496
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
> @@ -111,6 +111,7 @@ stdenv.mkDerivation rec {
>      license = licenses.mit; # Expat version
>      platforms = if withLibraries then platforms.linux else platforms.unix;
>      maintainers = with maintainers; [ primeos codyopel qyliss ];
> +    broken = stdenv.isDarwin; # because big sur doesn't support gcc stdenv and wayland doesn't build with clang

make it a little more readable. `because` isn't really needed as comments are usually there for explanation as well.
```suggestion
    # big sur doesn't support gcc stdenv and wayland doesn't build with clang
    broken = stdenv.isDarwin;
```
