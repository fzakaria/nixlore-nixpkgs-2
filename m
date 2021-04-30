From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsclite: Remove the confdir configure option (fix #121088)
Date: Fri, 30 Apr 2021 11:22:01 +0000
Message-ID: <121247.rc623803686@nixpkgs.nixlore.dev>
In-Reply-To: <121247.rc623798611@nixpkgs.nixlore.dev>
References: <121247@nixpkgs.nixlore.dev> <121247.rc623798611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121247#discussion_r623803686
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
> @@ -58,8 +57,8 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ autoreconfHook pkg-config perl ];
>  
>    buildInputs = [ python3 ]
> -    ++ lib.optionals stdenv.isLinux [ dbus polkit systemd ]
> -    ++ lib.optionals stdenv.isDarwin [ IOKit ];
> +                ++ lib.optionals stdenv.isLinux [ dbus polkit systemd ]
> +                ++ lib.optionals stdenv.isDarwin [ IOKit ];

Fixed, sorry, shouldn't have let that through.
