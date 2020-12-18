From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.15.1 -> 4.16.1.2
Date: Fri, 18 Dec 2020 22:54:31 +0000
Message-ID: <107126.rc546129210@nixpkgs.nixlore.dev>
In-Reply-To: <107126.patch.08725b90e9c7@nixpkgs.nixlore.dev>
References: <107126@nixpkgs.nixlore.dev> <107126.patch.08725b90e9c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107126#discussion_r546129210
X-GitHub-Login: makefu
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

"small"

edit: maybe a patchfile would make more sense here instead of a large multi-expression `sed` (or rather `substituteInPlace`) command. However this is not a blocking issue for me.
