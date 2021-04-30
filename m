From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsclite: Remove the confdir configure option (fix #121088)
Date: Fri, 30 Apr 2021 11:11:26 +0000
Message-ID: <121247.rc623798611@nixpkgs.nixlore.dev>
In-Reply-To: <121247.patch.7460ef9c33eb@nixpkgs.nixlore.dev>
References: <121247@nixpkgs.nixlore.dev> <121247.patch.7460ef9c33eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121247#discussion_r623798611
X-GitHub-Login: SuperSandro2000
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

We usually do not intent lines like this in nixpkgs.
