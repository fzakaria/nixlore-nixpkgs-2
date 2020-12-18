From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.15.1 -> 4.16.1.2
Date: Fri, 18 Dec 2020 01:36:23 +0000
Message-ID: <107126.rc545516229@nixpkgs.nixlore.dev>
In-Reply-To: <107126.patch.08725b90e9c7@nixpkgs.nixlore.dev>
References: <107126@nixpkgs.nixlore.dev> <107126.patch.08725b90e9c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107126#discussion_r545516229
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
> @@ -28,14 +28,24 @@ stdenv.mkDerivation rec {
> [...]
> +    "--enable-ndb"
>      "--localstatedir=/var"
>      "--sharedstatedir=/com"
>    ];
>  
> -  postPatch = ''
> -    # For Python3, the original expression evaluates as 'python3.4' but we want 'python3.4m' here
> -    substituteInPlace configure.ac --replace 'python''${PYTHON_VERSION}' ${python.executable}

This didn't apply cleanly anymore.
I am not 100% sure WHY we wanted 3.4m here, but it seems to work fine without this line.

@copumpkin any idea? :)
