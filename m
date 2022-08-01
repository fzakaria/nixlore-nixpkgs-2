From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iaito: 5.7.0 -> 5.7.2
Date: Mon, 01 Aug 2022 23:00:17 +0000
Message-ID: <184625.rc934980112@nixpkgs.nixlore.dev>
In-Reply-To: <184625.rc934972175@nixpkgs.nixlore.dev>
References: <184625@nixpkgs.nixlore.dev> <184625.rc934972175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184625#discussion_r934980112
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/iaito/default.nix b/pkgs/tools/security/iaito/default.nix
> @@ -1,61 +1,65 @@
> [...]
>      rev = version;
> -    fetchSubmodules = true;
> -    sha256 = "sha256-qEJTsS669eEwo2iiuybN72O5oopCaGEkju8+ekjw2zk=";
> +    sha256 = "sha256-5/G5wfdc6aua90XLP3B7Ruy8F3NTXzWfQE6yVDZ0rX8=";
>    };
>  
> -  nativeBuildInputs = [ pkg-config qttools wrapQtAppsHook zip ];
> +  nativeBuildInputs = [ meson ninja pkg-config python3 qttools wrapQtAppsHook ];

That Makefile requires a lot of dancing around with patches and flags and such. There's also a hardcoded `-j` flag which I forgot to remove. I wanted to simplify the build process and looked at how other distros package this: primarily CMake was used, but it was removed in this release in favor of Meson, so I gave Meson a shot.
