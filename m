From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqalculate: build with readline80
Date: Fri, 05 Mar 2021 16:20:33 +0000
Message-ID: <115201.rc588435872@nixpkgs.nixlore.dev>
In-Reply-To: <115201.rc588429901@nixpkgs.nixlore.dev>
References: <115201@nixpkgs.nixlore.dev> <115201.rc588429901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115201#discussion_r588435872
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libqalculate/default.nix b/pkgs/development/libraries/libqalculate/default.nix
> @@ -16,7 +16,6 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ intltool pkg-config autoreconfHook doxygen ];
>    buildInputs = [ curl gettext libiconv readline ];
> -  configureFlags = ["--with-readline=${readline.dev}"];

99% sure. I took it away and looked at the `configure` output during the build: it found readline. Further, when I took away that line, it revealed a compilation error due to the readline version being too old (libqalculate needs the function `rl_clear_visible_line` which is in `readline70` and later in nixpkgs). I think previously we were not actually exercising the readline support at all.
