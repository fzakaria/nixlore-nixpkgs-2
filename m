From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add espeak-ng support to brltty
Date: Sat, 26 Mar 2022 11:03:50 +0000
Message-ID: <136046.rc835751873@nixpkgs.nixlore.dev>
In-Reply-To: <136046.patch.8947899aaf93@nixpkgs.nixlore.dev>
References: <136046@nixpkgs.nixlore.dev> <136046.patch.8947899aaf93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136046#discussion_r835751873
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/brltty/default.nix b/pkgs/tools/misc/brltty/default.nix
> @@ -13,10 +14,12 @@ stdenv.mkDerivation rec {
>      sha256 = "14psxwlvgyi2fj1zh8rfykyjcjaya8xa7yg574bxd8y8n49n8hvb";
>    };
>  
> -  nativeBuildInputs = [ pkg-config python3.pkgs.cython tcl ];
> -  buildInputs = [ bluez ]
> +  nativeBuildInputs = [ pkg-config python3.pkgs.cython tcl ]
> +    ++ lib.optional espeak-ngSupport espeak-ng;

What is the reason for adding this to `nativeBuildInputs` as well? It sounds like a purely runtime dependency and build seems to produce the same output without it here.
