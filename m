From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.15.1 -> 4.16.1.2
Date: Mon, 21 Dec 2020 14:54:33 +0000
Message-ID: <107126.rc546750272@nixpkgs.nixlore.dev>
In-Reply-To: <107126.rc546129210@nixpkgs.nixlore.dev>
References: <107126@nixpkgs.nixlore.dev> <107126.rc546129210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107126#discussion_r546750272
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
> @@ -28,14 +28,24 @@ stdenv.mkDerivation rec {
> [...]
>      "--localstatedir=/var"
>      "--sharedstatedir=/com"
>    ];
>  
> -  postPatch = ''
> -    # For Python3, the original expression evaluates as 'python3.4' but we want 'python3.4m' here
> -    substituteInPlace configure.ac --replace 'python''${PYTHON_VERSION}' ${python.executable}
> +  # Small fixes for ndb

Yeah, I was just lazy. Updared
