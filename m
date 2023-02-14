From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvisual: disable building examples when cross compiling
Date: Tue, 14 Feb 2023 11:39:07 +0000
Message-ID: <216302.rc1105688040@nixpkgs.nixlore.dev>
In-Reply-To: <216302.patch.11b095e8805a@nixpkgs.nixlore.dev>
References: <216302@nixpkgs.nixlore.dev> <216302.patch.11b095e8805a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216302#discussion_r1105688040
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvisual/default.nix b/pkgs/development/libraries/libvisual/default.nix
> @@ -16,12 +18,9 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ SDL glib ];
> +  buildInputs = lib.optional withExamples SDL ++ [ glib ];

The ordering is deliberately kept to reduce rebuilds.
